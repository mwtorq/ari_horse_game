import SceneKit
import UIKit

/// Soft HT SoftCapBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJWCBlooms(on: root)
        addJWCStems(on: root)
        addJWCLeaves(on: root)
        addJWCBees(on: root)
        addJWCDew(on: root)
        addJWCGrass(on: root)
        addJWCButterfly(on: root)
        addJWCStone(on: root)
        addJWCSoil(on: root)
        addJWCCloth(on: root)
        addJWCBase(on: root)
        addJWCShadow(on: root)
        polishSoftCapBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addJWCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJWCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWCStems(on root: SCNNode) {
        if root.childNode(withName: "htJWCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJWCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJWCBees(on root: SCNNode) {
        if root.childNode(withName: "htJWCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWCDew(on root: SCNNode) {
        if root.childNode(withName: "htJWCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJWCGrass(on root: SCNNode) {
        if root.childNode(withName: "htJWCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJWCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJWCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWCStone(on root: SCNNode) {
        if root.childNode(withName: "htJWCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWCSoil(on root: SCNNode) {
        if root.childNode(withName: "htJWCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCapBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWCCloth(on root: SCNNode) {
        if root.childNode(withName: "htJWCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCapBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWCBase(on root: SCNNode) {
        if root.childNode(withName: "htJWCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCapBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWCShadow(on root: SCNNode) {
        if root.childNode(withName: "htJWCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCapBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
