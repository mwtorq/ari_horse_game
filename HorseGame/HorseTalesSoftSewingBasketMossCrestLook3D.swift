import SceneKit
import UIKit

/// Soft HT SoftSewingBasketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSewingBasketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHniBlooms(on: root)
        addHniStems(on: root)
        addHniLeaves(on: root)
        addHniBees(on: root)
        addHniDew(on: root)
        addHniGrass(on: root)
        addHniButterfly(on: root)
        addHniStone(on: root)
        addHniSoil(on: root)
        addHniCloth(on: root)
        addHniBase(on: root)
        addHniShadow(on: root)
        polishSoftSewingBasketMossCrestMaterials(on: root)
    }

    private static func addHniBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHniBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHniBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSewingBasketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHniStems(on root: SCNNode) {
        if root.childNode(withName: "htHniStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHniStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSewingBasketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHniLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHniLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHniLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSewingBasketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHniBees(on root: SCNNode) {
        if root.childNode(withName: "htHniBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHniBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSewingBasketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHniDew(on root: SCNNode) {
        if root.childNode(withName: "htHniDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHniDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSewingBasketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHniGrass(on root: SCNNode) {
        if root.childNode(withName: "htHniGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHniGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSewingBasketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHniButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHniButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHniButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSewingBasketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHniStone(on root: SCNNode) {
        if root.childNode(withName: "htHniStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHniStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSewingBasketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHniSoil(on root: SCNNode) {
        if root.childNode(withName: "htHniSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHniSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSewingBasketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHniCloth(on root: SCNNode) {
        if root.childNode(withName: "htHniCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHniCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSewingBasketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHniBase(on root: SCNNode) {
        if root.childNode(withName: "htHniBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHniBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSewingBasketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHniShadow(on root: SCNNode) {
        if root.childNode(withName: "htHniShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHniShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSewingBasketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSewingBasketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
