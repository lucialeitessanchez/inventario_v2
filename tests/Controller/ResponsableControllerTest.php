<?php

namespace App\Test\Controller;

use App\Entity\Responsable;
use Doctrine\ORM\EntityManagerInterface;
use Doctrine\ORM\EntityRepository;
use Symfony\Bundle\FrameworkBundle\KernelBrowser;
use Symfony\Bundle\FrameworkBundle\Test\WebTestCase;

class ResponsableControllerTest extends WebTestCase
{
    private KernelBrowser $client;
    private EntityManagerInterface $manager;
    private EntityRepository $repository;
    private string $path = '/responsable/';

    protected function setUp(): void
    {
        $this->client = static::createClient();
        $this->manager = (static::getContainer()->get('doctrine'))->getManager();
        $this->repository = $this->manager->getRepository(Responsable::class);

        foreach ($this->repository->findAll() as $object) {
            $this->manager->remove($object);
        }

        $this->manager->flush();
    }

    public function testIndex(): void
    {
        $crawler = $this->client->request('GET', $this->path);

        self::assertResponseStatusCodeSame(200);
        self::assertPageTitleContains('Responsable index');

        // Use the $crawler to perform additional assertions e.g.
        // self::assertSame('Some text on the page', $crawler->filter('.p')->first());
    }

    public function testNew(): void
    {
        $this->markTestIncomplete();
        $this->client->request('GET', sprintf('%snew', $this->path));

        self::assertResponseStatusCodeSame(200);

        $this->client->submitForm('Save', [
            'responsable[nombre]' => 'Testing',
            'responsable[dni]' => 'Testing',
            'responsable[funcionario]' => 'Testing',
            'responsable[cargo]' => 'Testing',
            'responsable[fechaBaja]' => 'Testing',
            'responsable[areaIdArea]' => 'Testing',
            'responsable[oficinaIdOficina]' => 'Testing',
            'responsable[user_id]' => 'Testing',
        ]);

        self::assertResponseRedirects('/sweet/food/');

        self::assertSame(1, $this->getRepository()->count([]));
    }

    public function testShow(): void
    {
        $this->markTestIncomplete();
        $fixture = new Responsable();
        $fixture->setNombre('My Title');
        $fixture->setDni('My Title');
        $fixture->setFuncionario('My Title');
        $fixture->setCargo('My Title');
        $fixture->setFechaBaja('My Title');
        $fixture->setAreaIdArea('My Title');
        $fixture->setOficinaIdOficina('My Title');
        $fixture->setUser_id('My Title');

        $this->repository->add($fixture, true);

        $this->client->request('GET', sprintf('%s%s', $this->path, $fixture->getId()));

        self::assertResponseStatusCodeSame(200);
        self::assertPageTitleContains('Responsable');

        // Use assertions to check that the properties are properly displayed.
    }

    public function testEdit(): void
    {
        $this->markTestIncomplete();
        $fixture = new Responsable();
        $fixture->setNombre('Value');
        $fixture->setDni('Value');
        $fixture->setFuncionario('Value');
        $fixture->setCargo('Value');
        $fixture->setFechaBaja('Value');
        $fixture->setAreaIdArea('Value');
        $fixture->setOficinaIdOficina('Value');
        $fixture->setUser_id('Value');

        $this->manager->persist($fixture);
        $this->manager->flush();

        $this->client->request('GET', sprintf('%s%s/edit', $this->path, $fixture->getId()));

        $this->client->submitForm('Update', [
            'responsable[nombre]' => 'Something New',
            'responsable[dni]' => 'Something New',
            'responsable[funcionario]' => 'Something New',
            'responsable[cargo]' => 'Something New',
            'responsable[fechaBaja]' => 'Something New',
            'responsable[areaIdArea]' => 'Something New',
            'responsable[oficinaIdOficina]' => 'Something New',
            'responsable[user_id]' => 'Something New',
        ]);

        self::assertResponseRedirects('/responsable/');

        $fixture = $this->repository->findAll();

        self::assertSame('Something New', $fixture[0]->getNombre());
        self::assertSame('Something New', $fixture[0]->getDni());
        self::assertSame('Something New', $fixture[0]->getFuncionario());
        self::assertSame('Something New', $fixture[0]->getCargo());
        self::assertSame('Something New', $fixture[0]->getFechaBaja());
        self::assertSame('Something New', $fixture[0]->getAreaIdArea());
        self::assertSame('Something New', $fixture[0]->getOficinaIdOficina());
        self::assertSame('Something New', $fixture[0]->getUser_id());
    }

    public function testRemove(): void
    {
        $this->markTestIncomplete();
        $fixture = new Responsable();
        $fixture->setNombre('Value');
        $fixture->setDni('Value');
        $fixture->setFuncionario('Value');
        $fixture->setCargo('Value');
        $fixture->setFechaBaja('Value');
        $fixture->setAreaIdArea('Value');
        $fixture->setOficinaIdOficina('Value');
        $fixture->setUser_id('Value');

        $$this->manager->remove($fixture);
        $this->manager->flush();

        $this->client->request('GET', sprintf('%s%s', $this->path, $fixture->getId()));
        $this->client->submitForm('Delete');

        self::assertResponseRedirects('/responsable/');
        self::assertSame(0, $this->repository->count([]));
    }
}
