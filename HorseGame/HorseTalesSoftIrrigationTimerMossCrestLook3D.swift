import SceneKit
import UIKit

/// Soft HT SoftIrrigationTimerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIrrigationTimerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDQFBlooms(on: root)
        addDQFStems(on: root)
        addDQFLeaves(on: root)
        addDQFBees(on: root)
        addDQFDew(on: root)
        addDQFGrass(on: root)
        addDQFButterfly(on: root)
        addDQFStone(on: root)
        addDQFSoil(on: root)
        addDQFCloth(on: root)
        addDQFBase(on: root)
        addDQFShadow(on: root)
        polishSoftIrrigationTimerMossCrestMaterials(on: root)
    }

    private static func addDQFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDQFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softIrrigationTimerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQFStems(on root: SCNNode) {
        if root.childNode(withName: "htDQFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softIrrigationTimerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDQFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softIrrigationTimerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDQFBees(on root: SCNNode) {
        if root.childNode(withName: "htDQFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softIrrigationTimerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQFDew(on root: SCNNode) {
        if root.childNode(withName: "htDQFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softIrrigationTimerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDQFGrass(on root: SCNNode) {
        if root.childNode(withName: "htDQFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softIrrigationTimerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDQFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDQFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softIrrigationTimerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQFStone(on root: SCNNode) {
        if root.childNode(withName: "htDQFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softIrrigationTimerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQFSoil(on root: SCNNode) {
        if root.childNode(withName: "htDQFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softIrrigationTimerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQFCloth(on root: SCNNode) {
        if root.childNode(withName: "htDQFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softIrrigationTimerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQFBase(on root: SCNNode) {
        if root.childNode(withName: "htDQFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softIrrigationTimerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQFShadow(on root: SCNNode) {
        if root.childNode(withName: "htDQFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softIrrigationTimerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIrrigationTimerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
