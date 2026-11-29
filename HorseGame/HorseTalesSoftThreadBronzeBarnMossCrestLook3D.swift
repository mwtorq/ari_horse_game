import SceneKit
import UIKit

/// Soft HT SoftThreadBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreadBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJYOBlooms(on: root)
        addJYOStems(on: root)
        addJYOLeaves(on: root)
        addJYOBees(on: root)
        addJYODew(on: root)
        addJYOGrass(on: root)
        addJYOButterfly(on: root)
        addJYOStone(on: root)
        addJYOSoil(on: root)
        addJYOCloth(on: root)
        addJYOBase(on: root)
        addJYOShadow(on: root)
        polishSoftThreadBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addJYOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJYOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreadBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYOStems(on root: SCNNode) {
        if root.childNode(withName: "htJYOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreadBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJYOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreadBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJYOBees(on root: SCNNode) {
        if root.childNode(withName: "htJYOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreadBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYODew(on root: SCNNode) {
        if root.childNode(withName: "htJYODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreadBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJYOGrass(on root: SCNNode) {
        if root.childNode(withName: "htJYOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreadBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJYOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJYOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreadBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYOStone(on root: SCNNode) {
        if root.childNode(withName: "htJYOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreadBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYOSoil(on root: SCNNode) {
        if root.childNode(withName: "htJYOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softThreadBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYOCloth(on root: SCNNode) {
        if root.childNode(withName: "htJYOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softThreadBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYOBase(on root: SCNNode) {
        if root.childNode(withName: "htJYOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softThreadBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYOShadow(on root: SCNNode) {
        if root.childNode(withName: "htJYOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softThreadBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreadBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
