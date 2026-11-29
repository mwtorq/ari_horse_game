import SceneKit
import UIKit

/// Soft HT SoftBitLooseRingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitLooseRingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHZGBlooms(on: root)
        addHZGStems(on: root)
        addHZGLeaves(on: root)
        addHZGBees(on: root)
        addHZGDew(on: root)
        addHZGGrass(on: root)
        addHZGButterfly(on: root)
        addHZGStone(on: root)
        addHZGSoil(on: root)
        addHZGCloth(on: root)
        addHZGBase(on: root)
        addHZGShadow(on: root)
        polishSoftBitLooseRingMossCrestMaterials(on: root)
    }

    private static func addHZGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHZGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitLooseRingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZGStems(on root: SCNNode) {
        if root.childNode(withName: "htHZGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitLooseRingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHZGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitLooseRingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHZGBees(on root: SCNNode) {
        if root.childNode(withName: "htHZGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitLooseRingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZGDew(on root: SCNNode) {
        if root.childNode(withName: "htHZGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitLooseRingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHZGGrass(on root: SCNNode) {
        if root.childNode(withName: "htHZGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitLooseRingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHZGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHZGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitLooseRingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZGStone(on root: SCNNode) {
        if root.childNode(withName: "htHZGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitLooseRingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZGSoil(on root: SCNNode) {
        if root.childNode(withName: "htHZGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBitLooseRingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZGCloth(on root: SCNNode) {
        if root.childNode(withName: "htHZGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBitLooseRingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZGBase(on root: SCNNode) {
        if root.childNode(withName: "htHZGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBitLooseRingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZGShadow(on root: SCNNode) {
        if root.childNode(withName: "htHZGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBitLooseRingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitLooseRingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
