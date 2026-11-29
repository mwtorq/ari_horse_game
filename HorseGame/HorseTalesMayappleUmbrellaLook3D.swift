import SceneKit
import UIKit

/// Soft HT MayappleUmbrella accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesMayappleUmbrellaLook3D {

    static func applyAll(on root: SCNNode) {
        addMpaBlooms(on: root)
        addMpaStems(on: root)
        addMpaLeaves(on: root)
        addMpaBees(on: root)
        addMpaDew(on: root)
        addMpaGrass(on: root)
        addMpaButterfly(on: root)
        addMpaStone(on: root)
        addMpaSoil(on: root)
        addMpaCloth(on: root)
        addMpaBase(on: root)
        addMpaShadow(on: root)
        polishMayappleUmbrellaMaterials(on: root)
    }

    private static func addMpaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMpaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpaBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.mayappleUmbrellaBloom(index: i)
            b.position = SCNVector3(p.x + 0.5 + Float(i % 4) * 0.12, 0.2, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMpaStems(on root: SCNNode) {
        if root.childNode(withName: "htMpaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpaStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.mayappleUmbrellaStem(index: i)
            st.position = SCNVector3(p.x + 0.5 + Float(i % 4) * 0.12, 0.1, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMpaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMpaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpaLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.mayappleUmbrellaLeaf(index: i)
            l.position = SCNVector3(p.x + 0.45 + Float(i) * 0.12, 0.23, p.z + 0.35)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMpaBees(on root: SCNNode) {
        if root.childNode(withName: "htMpaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpaBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.mayappleUmbrellaBee(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i) * 0.12, 0.3, p.z + 0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMpaDew(on root: SCNNode) {
        if root.childNode(withName: "htMpaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpaDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.mayappleUmbrellaDew(index: i)
            d.position = SCNVector3(p.x + 0.55 + Float(i) * 0.08, 0.12, p.z + 0.45)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMpaGrass(on root: SCNNode) {
        if root.childNode(withName: "htMpaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpaGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.mayappleUmbrellaGrass(index: i)
            g.position = SCNVector3(p.x + 0.4 + Float(i) * 0.1, 0.22, p.z + 0.3)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMpaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMpaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpaButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.mayappleUmbrellaButterfly(index: i)
            b.position = SCNVector3(p.x + 0.65 + Float(i) * 0.2, 0.36, p.z + 0.55)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMpaStone(on root: SCNNode) {
        if root.childNode(withName: "htMpaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpaStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.mayappleUmbrellaStone(index: i)
            st.position = SCNVector3(p.x + 0.35 + Float(i) * 0.18, 0.05, p.z + 0.55)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMpaSoil(on root: SCNNode) {
        if root.childNode(withName: "htMpaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpaSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.mayappleUmbrellaSoil()
        so.position = SCNVector3(p.x + 0.65, 0.03, p.z + 0.45)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addMpaCloth(on root: SCNNode) {
        if root.childNode(withName: "htMpaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpaCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.mayappleUmbrellaCloth()
        c.position = SCNVector3(p.x + 0.65, 0.04, p.z + 0.45)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addMpaBase(on root: SCNNode) {
        if root.childNode(withName: "htMpaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpaBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.mayappleUmbrellaBase()
        b.position = SCNVector3(p.x + 0.65, 0.01, p.z + 0.45)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addMpaShadow(on root: SCNNode) {
        if root.childNode(withName: "htMpaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpaShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.mayappleUmbrellaShadow()
        sh.position = SCNVector3(p.x + 0.65, 0.005, p.z + 0.45)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishMayappleUmbrellaMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
