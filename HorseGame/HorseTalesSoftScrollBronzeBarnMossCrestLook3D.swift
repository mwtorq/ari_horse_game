import SceneKit
import UIKit

/// Soft HT SoftScrollBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrollBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJIOBlooms(on: root)
        addJIOStems(on: root)
        addJIOLeaves(on: root)
        addJIOBees(on: root)
        addJIODew(on: root)
        addJIOGrass(on: root)
        addJIOButterfly(on: root)
        addJIOStone(on: root)
        addJIOSoil(on: root)
        addJIOCloth(on: root)
        addJIOBase(on: root)
        addJIOShadow(on: root)
        polishSoftScrollBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addJIOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJIOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrollBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIOStems(on root: SCNNode) {
        if root.childNode(withName: "htJIOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrollBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJIOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrollBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJIOBees(on root: SCNNode) {
        if root.childNode(withName: "htJIOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrollBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIODew(on root: SCNNode) {
        if root.childNode(withName: "htJIODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrollBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJIOGrass(on root: SCNNode) {
        if root.childNode(withName: "htJIOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrollBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJIOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJIOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrollBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIOStone(on root: SCNNode) {
        if root.childNode(withName: "htJIOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrollBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIOSoil(on root: SCNNode) {
        if root.childNode(withName: "htJIOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softScrollBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIOCloth(on root: SCNNode) {
        if root.childNode(withName: "htJIOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softScrollBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIOBase(on root: SCNNode) {
        if root.childNode(withName: "htJIOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softScrollBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIOShadow(on root: SCNNode) {
        if root.childNode(withName: "htJIOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softScrollBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrollBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
