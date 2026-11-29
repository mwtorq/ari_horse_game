import SceneKit
import UIKit

/// Soft HT SoftNeedleBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKCGBlooms(on: root)
        addKCGStems(on: root)
        addKCGLeaves(on: root)
        addKCGBees(on: root)
        addKCGDew(on: root)
        addKCGGrass(on: root)
        addKCGButterfly(on: root)
        addKCGStone(on: root)
        addKCGSoil(on: root)
        addKCGCloth(on: root)
        addKCGBase(on: root)
        addKCGShadow(on: root)
        polishSoftNeedleBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addKCGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKCGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCGStems(on root: SCNNode) {
        if root.childNode(withName: "htKCGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKCGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKCGBees(on root: SCNNode) {
        if root.childNode(withName: "htKCGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCGDew(on root: SCNNode) {
        if root.childNode(withName: "htKCGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKCGGrass(on root: SCNNode) {
        if root.childNode(withName: "htKCGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKCGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKCGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCGStone(on root: SCNNode) {
        if root.childNode(withName: "htKCGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCGSoil(on root: SCNNode) {
        if root.childNode(withName: "htKCGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNeedleBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCGCloth(on root: SCNNode) {
        if root.childNode(withName: "htKCGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNeedleBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCGBase(on root: SCNNode) {
        if root.childNode(withName: "htKCGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNeedleBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCGShadow(on root: SCNNode) {
        if root.childNode(withName: "htKCGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNeedleBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
