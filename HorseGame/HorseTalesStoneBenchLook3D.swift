import SceneKit
import UIKit

/// Soft HT StoneBench accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesStoneBenchLook3D {

    static func applyAll(on root: SCNNode) {
        addStoneSeat(on: root)
        addStoneLegs(on: root)
        addStoneBack(on: root)
        addStoneCushion(on: root)
        addStoneMoss(on: root)
        addStonePlanter(on: root)
        addStoneBlooms(on: root)
        addStonePath(on: root)
        addStoneLantern(on: root)
        addStoneBook(on: root)
        addStoneBase(on: root)
        addStoneShadow(on: root)
        polishStoneBenchMaterials(on: root)
    }

    private static func addStoneSeat(on root: SCNNode) {
        if root.childNode(withName: "htStoneSeat", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStoneSeat"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.stoneBenchSeat()
        s.position = SCNVector3(p.x - 0.5, 0.45, p.z - 1.5)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addStoneLegs(on root: SCNNode) {
        if root.childNode(withName: "htStoneLegs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStoneLegs"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let l = GeometryKit3D.stoneBenchLeg(index: i)
            l.position = SCNVector3(p.x - 0.5 + Float(i) * 1.0 - 0.5, 0.2, p.z - 1.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addStoneBack(on root: SCNNode) {
        if root.childNode(withName: "htStoneBack", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStoneBack"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.stoneBenchBack()
        b.position = SCNVector3(p.x - 0.5, 0.7, p.z - 1.7)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addStoneCushion(on root: SCNNode) {
        if root.childNode(withName: "htStoneCushion", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStoneCushion"
        let p = WorldCoords3D.place(.lawn)
        let c = GeometryKit3D.stoneBenchCushion()
        c.position = SCNVector3(p.x - 0.5, 0.55, p.z - 1.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addStoneMoss(on root: SCNNode) {
        if root.childNode(withName: "htStoneMoss", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStoneMoss"
        let p = WorldCoords3D.place(.lawn)
        let m = GeometryKit3D.stoneBenchMoss()
        m.position = SCNVector3(p.x + 0.1, 0.52, p.z - 1.55)
        group.addChildNode(m)
        root.addChildNode(group)
    }

    private static func addStonePlanter(on root: SCNNode) {
        if root.childNode(withName: "htStonePlanter", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStonePlanter"
        let p = WorldCoords3D.place(.lawn)
        let pot = GeometryKit3D.stoneBenchPlanter()
        pot.position = SCNVector3(p.x + 0.5, 0.12, p.z - 1.3)
        group.addChildNode(pot)
        root.addChildNode(group)
    }

    private static func addStoneBlooms(on root: SCNNode) {
        if root.childNode(withName: "htStoneBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStoneBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let f = GeometryKit3D.stoneBenchBloom(index: i)
            f.position = SCNVector3(p.x + 0.45 + Float(i) * 0.08, 0.3, p.z - 1.3)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addStonePath(on root: SCNNode) {
        if root.childNode(withName: "htStonePath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStonePath"
        let p = WorldCoords3D.place(.lawn)
        let path = GeometryKit3D.stoneBenchPath()
        path.position = SCNVector3(p.x - 0.5, 0.02, p.z - 0.8)
        group.addChildNode(path)
        root.addChildNode(group)
    }

    private static func addStoneLantern(on root: SCNNode) {
        if root.childNode(withName: "htStoneLantern", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStoneLantern"
        let p = WorldCoords3D.place(.lawn)
        let l = GeometryKit3D.stoneBenchLantern()
        l.position = SCNVector3(p.x - 1.3, 0.7, p.z - 1.5)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addStoneBook(on root: SCNNode) {
        if root.childNode(withName: "htStoneBook", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStoneBook"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.stoneBenchBook()
        b.position = SCNVector3(p.x - 0.3, 0.6, p.z - 1.45)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addStoneBase(on root: SCNNode) {
        if root.childNode(withName: "htStoneBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStoneBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.stoneBenchBase()
        b.position = SCNVector3(p.x - 0.5, 0.01, p.z - 1.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addStoneShadow(on root: SCNNode) {
        if root.childNode(withName: "htStoneShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStoneShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.stoneBenchShadow()
        sh.position = SCNVector3(p.x - 0.5, 0.005, p.z - 1.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishStoneBenchMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
