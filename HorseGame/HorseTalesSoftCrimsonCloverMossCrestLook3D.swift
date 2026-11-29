import SceneKit
import UIKit

/// Soft HT SoftCrimsonCloverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrimsonCloverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAAMBlooms(on: root)
        addAAMStems(on: root)
        addAAMLeaves(on: root)
        addAAMBees(on: root)
        addAAMDew(on: root)
        addAAMGrass(on: root)
        addAAMButterfly(on: root)
        addAAMStone(on: root)
        addAAMSoil(on: root)
        addAAMCloth(on: root)
        addAAMBase(on: root)
        addAAMShadow(on: root)
        polishSoftCrimsonCloverMossCrestMaterials(on: root)
    }

    private static func addAAMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAAMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAMBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrimsonCloverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAMStems(on root: SCNNode) {
        if root.childNode(withName: "htAAMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAMStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrimsonCloverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAAMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAMLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrimsonCloverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAAMBees(on root: SCNNode) {
        if root.childNode(withName: "htAAMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAMBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrimsonCloverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAMDew(on root: SCNNode) {
        if root.childNode(withName: "htAAMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAMDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrimsonCloverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAAMGrass(on root: SCNNode) {
        if root.childNode(withName: "htAAMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAMGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrimsonCloverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAAMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAAMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAMButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrimsonCloverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAMStone(on root: SCNNode) {
        if root.childNode(withName: "htAAMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAMStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrimsonCloverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAMSoil(on root: SCNNode) {
        if root.childNode(withName: "htAAMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAMSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrimsonCloverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAMCloth(on root: SCNNode) {
        if root.childNode(withName: "htAAMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAMCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrimsonCloverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAMBase(on root: SCNNode) {
        if root.childNode(withName: "htAAMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAMBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrimsonCloverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAMShadow(on root: SCNNode) {
        if root.childNode(withName: "htAAMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAMShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrimsonCloverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrimsonCloverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
