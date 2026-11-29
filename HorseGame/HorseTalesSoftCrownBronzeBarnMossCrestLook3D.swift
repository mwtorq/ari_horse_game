import SceneKit
import UIKit

/// Soft HT SoftCrownBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrownBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJGCBlooms(on: root)
        addJGCStems(on: root)
        addJGCLeaves(on: root)
        addJGCBees(on: root)
        addJGCDew(on: root)
        addJGCGrass(on: root)
        addJGCButterfly(on: root)
        addJGCStone(on: root)
        addJGCSoil(on: root)
        addJGCCloth(on: root)
        addJGCBase(on: root)
        addJGCShadow(on: root)
        polishSoftCrownBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addJGCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJGCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrownBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGCStems(on root: SCNNode) {
        if root.childNode(withName: "htJGCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrownBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJGCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrownBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJGCBees(on root: SCNNode) {
        if root.childNode(withName: "htJGCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrownBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGCDew(on root: SCNNode) {
        if root.childNode(withName: "htJGCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrownBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJGCGrass(on root: SCNNode) {
        if root.childNode(withName: "htJGCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrownBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJGCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJGCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrownBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGCStone(on root: SCNNode) {
        if root.childNode(withName: "htJGCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrownBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGCSoil(on root: SCNNode) {
        if root.childNode(withName: "htJGCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrownBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGCCloth(on root: SCNNode) {
        if root.childNode(withName: "htJGCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrownBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGCBase(on root: SCNNode) {
        if root.childNode(withName: "htJGCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrownBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGCShadow(on root: SCNNode) {
        if root.childNode(withName: "htJGCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrownBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrownBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
