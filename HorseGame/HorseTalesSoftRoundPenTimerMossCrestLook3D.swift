import SceneKit
import UIKit

/// Soft HT SoftRoundPenTimerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundPenTimerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHCGBlooms(on: root)
        addHCGStems(on: root)
        addHCGLeaves(on: root)
        addHCGBees(on: root)
        addHCGDew(on: root)
        addHCGGrass(on: root)
        addHCGButterfly(on: root)
        addHCGStone(on: root)
        addHCGSoil(on: root)
        addHCGCloth(on: root)
        addHCGBase(on: root)
        addHCGShadow(on: root)
        polishSoftRoundPenTimerMossCrestMaterials(on: root)
    }

    private static func addHCGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHCGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundPenTimerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCGStems(on root: SCNNode) {
        if root.childNode(withName: "htHCGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundPenTimerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHCGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundPenTimerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHCGBees(on root: SCNNode) {
        if root.childNode(withName: "htHCGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundPenTimerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCGDew(on root: SCNNode) {
        if root.childNode(withName: "htHCGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundPenTimerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHCGGrass(on root: SCNNode) {
        if root.childNode(withName: "htHCGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundPenTimerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHCGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHCGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundPenTimerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCGStone(on root: SCNNode) {
        if root.childNode(withName: "htHCGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundPenTimerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCGSoil(on root: SCNNode) {
        if root.childNode(withName: "htHCGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRoundPenTimerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCGCloth(on root: SCNNode) {
        if root.childNode(withName: "htHCGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRoundPenTimerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCGBase(on root: SCNNode) {
        if root.childNode(withName: "htHCGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRoundPenTimerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCGShadow(on root: SCNNode) {
        if root.childNode(withName: "htHCGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRoundPenTimerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundPenTimerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
