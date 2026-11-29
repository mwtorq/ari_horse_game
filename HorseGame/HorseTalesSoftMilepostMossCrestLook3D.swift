import SceneKit
import UIKit

/// Soft HT SoftMilepostMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMilepostMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOfqBlooms(on: root)
        addOfqStems(on: root)
        addOfqLeaves(on: root)
        addOfqBees(on: root)
        addOfqDew(on: root)
        addOfqGrass(on: root)
        addOfqButterfly(on: root)
        addOfqStone(on: root)
        addOfqSoil(on: root)
        addOfqCloth(on: root)
        addOfqBase(on: root)
        addOfqShadow(on: root)
        polishSoftMilepostMossCrestMaterials(on: root)
    }

    private static func addOfqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOfqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOfqBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMilepostMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOfqStems(on root: SCNNode) {
        if root.childNode(withName: "htOfqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOfqStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMilepostMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOfqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOfqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOfqLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMilepostMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOfqBees(on root: SCNNode) {
        if root.childNode(withName: "htOfqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOfqBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMilepostMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOfqDew(on root: SCNNode) {
        if root.childNode(withName: "htOfqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOfqDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMilepostMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOfqGrass(on root: SCNNode) {
        if root.childNode(withName: "htOfqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOfqGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMilepostMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOfqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOfqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOfqButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMilepostMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOfqStone(on root: SCNNode) {
        if root.childNode(withName: "htOfqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOfqStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMilepostMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOfqSoil(on root: SCNNode) {
        if root.childNode(withName: "htOfqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOfqSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMilepostMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOfqCloth(on root: SCNNode) {
        if root.childNode(withName: "htOfqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOfqCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMilepostMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOfqBase(on root: SCNNode) {
        if root.childNode(withName: "htOfqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOfqBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMilepostMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOfqShadow(on root: SCNNode) {
        if root.childNode(withName: "htOfqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOfqShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMilepostMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMilepostMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
