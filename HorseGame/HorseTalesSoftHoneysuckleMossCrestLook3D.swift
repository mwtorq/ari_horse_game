import SceneKit
import UIKit

/// Soft HT SoftHoneysuckleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoneysuckleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZcqBlooms(on: root)
        addZcqStems(on: root)
        addZcqLeaves(on: root)
        addZcqBees(on: root)
        addZcqDew(on: root)
        addZcqGrass(on: root)
        addZcqButterfly(on: root)
        addZcqStone(on: root)
        addZcqSoil(on: root)
        addZcqCloth(on: root)
        addZcqBase(on: root)
        addZcqShadow(on: root)
        polishSoftHoneysuckleMossCrestMaterials(on: root)
    }

    private static func addZcqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZcqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZcqBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoneysuckleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZcqStems(on root: SCNNode) {
        if root.childNode(withName: "htZcqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZcqStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoneysuckleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZcqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZcqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZcqLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoneysuckleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZcqBees(on root: SCNNode) {
        if root.childNode(withName: "htZcqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZcqBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoneysuckleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZcqDew(on root: SCNNode) {
        if root.childNode(withName: "htZcqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZcqDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoneysuckleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZcqGrass(on root: SCNNode) {
        if root.childNode(withName: "htZcqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZcqGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoneysuckleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZcqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZcqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZcqButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoneysuckleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZcqStone(on root: SCNNode) {
        if root.childNode(withName: "htZcqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZcqStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoneysuckleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZcqSoil(on root: SCNNode) {
        if root.childNode(withName: "htZcqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZcqSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHoneysuckleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZcqCloth(on root: SCNNode) {
        if root.childNode(withName: "htZcqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZcqCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHoneysuckleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZcqBase(on root: SCNNode) {
        if root.childNode(withName: "htZcqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZcqBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHoneysuckleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZcqShadow(on root: SCNNode) {
        if root.childNode(withName: "htZcqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZcqShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHoneysuckleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoneysuckleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
