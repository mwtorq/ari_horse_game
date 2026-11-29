import SceneKit
import UIKit

/// Soft HT SoftMizzenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMizzenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRtqBlooms(on: root)
        addRtqStems(on: root)
        addRtqLeaves(on: root)
        addRtqBees(on: root)
        addRtqDew(on: root)
        addRtqGrass(on: root)
        addRtqButterfly(on: root)
        addRtqStone(on: root)
        addRtqSoil(on: root)
        addRtqCloth(on: root)
        addRtqBase(on: root)
        addRtqShadow(on: root)
        polishSoftMizzenMossCrestMaterials(on: root)
    }

    private static func addRtqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRtqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtqBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMizzenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRtqStems(on root: SCNNode) {
        if root.childNode(withName: "htRtqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtqStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMizzenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRtqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRtqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtqLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMizzenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRtqBees(on root: SCNNode) {
        if root.childNode(withName: "htRtqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtqBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMizzenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRtqDew(on root: SCNNode) {
        if root.childNode(withName: "htRtqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtqDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMizzenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRtqGrass(on root: SCNNode) {
        if root.childNode(withName: "htRtqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtqGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMizzenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRtqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRtqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtqButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMizzenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRtqStone(on root: SCNNode) {
        if root.childNode(withName: "htRtqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtqStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMizzenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRtqSoil(on root: SCNNode) {
        if root.childNode(withName: "htRtqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtqSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMizzenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRtqCloth(on root: SCNNode) {
        if root.childNode(withName: "htRtqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtqCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMizzenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRtqBase(on root: SCNNode) {
        if root.childNode(withName: "htRtqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtqBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMizzenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRtqShadow(on root: SCNNode) {
        if root.childNode(withName: "htRtqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtqShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMizzenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMizzenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
