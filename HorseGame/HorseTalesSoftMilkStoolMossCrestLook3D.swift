import SceneKit
import UIKit

/// Soft HT SoftMilkStoolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMilkStoolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addARYBlooms(on: root)
        addARYStems(on: root)
        addARYLeaves(on: root)
        addARYBees(on: root)
        addARYDew(on: root)
        addARYGrass(on: root)
        addARYButterfly(on: root)
        addARYStone(on: root)
        addARYSoil(on: root)
        addARYCloth(on: root)
        addARYBase(on: root)
        addARYShadow(on: root)
        polishSoftMilkStoolMossCrestMaterials(on: root)
    }

    private static func addARYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htARYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softMilkStoolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARYStems(on root: SCNNode) {
        if root.childNode(withName: "htARYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softMilkStoolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htARYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softMilkStoolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addARYBees(on root: SCNNode) {
        if root.childNode(withName: "htARYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softMilkStoolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARYDew(on root: SCNNode) {
        if root.childNode(withName: "htARYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softMilkStoolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addARYGrass(on root: SCNNode) {
        if root.childNode(withName: "htARYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softMilkStoolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addARYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htARYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softMilkStoolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARYStone(on root: SCNNode) {
        if root.childNode(withName: "htARYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softMilkStoolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARYSoil(on root: SCNNode) {
        if root.childNode(withName: "htARYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMilkStoolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARYCloth(on root: SCNNode) {
        if root.childNode(withName: "htARYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMilkStoolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARYBase(on root: SCNNode) {
        if root.childNode(withName: "htARYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMilkStoolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARYShadow(on root: SCNNode) {
        if root.childNode(withName: "htARYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMilkStoolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMilkStoolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
