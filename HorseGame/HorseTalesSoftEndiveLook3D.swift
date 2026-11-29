import SceneKit
import UIKit

/// Soft HT SoftEndive accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEndiveLook3D {

    static func applyAll(on root: SCNNode) {
        addEndBlooms(on: root)
        addEndStems(on: root)
        addEndLeaves(on: root)
        addEndBees(on: root)
        addEndDew(on: root)
        addEndGrass(on: root)
        addEndButterfly(on: root)
        addEndStone(on: root)
        addEndSoil(on: root)
        addEndCloth(on: root)
        addEndBase(on: root)
        addEndShadow(on: root)
        polishSoftEndiveMaterials(on: root)
    }

    private static func addEndBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEndBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEndBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softEndiveBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEndStems(on root: SCNNode) {
        if root.childNode(withName: "htEndStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEndStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softEndiveStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEndLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEndLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEndLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softEndiveLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEndBees(on root: SCNNode) {
        if root.childNode(withName: "htEndBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEndBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softEndiveBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEndDew(on root: SCNNode) {
        if root.childNode(withName: "htEndDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEndDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softEndiveDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEndGrass(on root: SCNNode) {
        if root.childNode(withName: "htEndGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEndGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softEndiveGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEndButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEndButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEndButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softEndiveButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEndStone(on root: SCNNode) {
        if root.childNode(withName: "htEndStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEndStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softEndiveStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEndSoil(on root: SCNNode) {
        if root.childNode(withName: "htEndSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEndSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEndiveSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEndCloth(on root: SCNNode) {
        if root.childNode(withName: "htEndCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEndCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEndiveCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEndBase(on root: SCNNode) {
        if root.childNode(withName: "htEndBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEndBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEndiveBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEndShadow(on root: SCNNode) {
        if root.childNode(withName: "htEndShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEndShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEndiveShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEndiveMaterials(on root: SCNNode) {
        root.enumerateChildNodes {{ node, _ in
            guard let name = node.name, name.hasPrefix("ht") else {{ return }}
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }}
    }}
}}
