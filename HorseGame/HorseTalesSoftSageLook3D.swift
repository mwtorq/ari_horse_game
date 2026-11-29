import SceneKit
import UIKit

/// Soft HT SoftSage accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSageLook3D {

    static func applyAll(on root: SCNNode) {
        addSgeBlooms(on: root)
        addSgeStems(on: root)
        addSgeLeaves(on: root)
        addSgeBees(on: root)
        addSgeDew(on: root)
        addSgeGrass(on: root)
        addSgeButterfly(on: root)
        addSgeStone(on: root)
        addSgeSoil(on: root)
        addSgeCloth(on: root)
        addSgeBase(on: root)
        addSgeShadow(on: root)
        polishSoftSageMaterials(on: root)
    }

    private static func addSgeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSgeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgeBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSageBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSgeStems(on root: SCNNode) {
        if root.childNode(withName: "htSgeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgeStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSageStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSgeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSgeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgeLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSageLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSgeBees(on root: SCNNode) {
        if root.childNode(withName: "htSgeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgeBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSageBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSgeDew(on root: SCNNode) {
        if root.childNode(withName: "htSgeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgeDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSageDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSgeGrass(on root: SCNNode) {
        if root.childNode(withName: "htSgeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgeGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSageGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSgeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSgeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgeButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSageButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSgeStone(on root: SCNNode) {
        if root.childNode(withName: "htSgeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgeStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSageStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSgeSoil(on root: SCNNode) {
        if root.childNode(withName: "htSgeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgeSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSageSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSgeCloth(on root: SCNNode) {
        if root.childNode(withName: "htSgeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgeCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSageCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSgeBase(on root: SCNNode) {
        if root.childNode(withName: "htSgeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgeBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSageBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSgeShadow(on root: SCNNode) {
        if root.childNode(withName: "htSgeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgeShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSageShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSageMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
