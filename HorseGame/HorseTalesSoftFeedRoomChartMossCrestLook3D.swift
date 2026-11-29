import SceneKit
import UIKit

/// Soft HT SoftFeedRoomChartMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedRoomChartMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHGLBlooms(on: root)
        addHGLStems(on: root)
        addHGLLeaves(on: root)
        addHGLBees(on: root)
        addHGLDew(on: root)
        addHGLGrass(on: root)
        addHGLButterfly(on: root)
        addHGLStone(on: root)
        addHGLSoil(on: root)
        addHGLCloth(on: root)
        addHGLBase(on: root)
        addHGLShadow(on: root)
        polishSoftFeedRoomChartMossCrestMaterials(on: root)
    }

    private static func addHGLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHGLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGLBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedRoomChartMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGLStems(on root: SCNNode) {
        if root.childNode(withName: "htHGLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGLStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedRoomChartMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHGLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGLLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedRoomChartMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHGLBees(on root: SCNNode) {
        if root.childNode(withName: "htHGLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGLBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedRoomChartMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGLDew(on root: SCNNode) {
        if root.childNode(withName: "htHGLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGLDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedRoomChartMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHGLGrass(on root: SCNNode) {
        if root.childNode(withName: "htHGLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGLGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedRoomChartMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHGLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHGLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGLButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedRoomChartMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGLStone(on root: SCNNode) {
        if root.childNode(withName: "htHGLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGLStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedRoomChartMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGLSoil(on root: SCNNode) {
        if root.childNode(withName: "htHGLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGLSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFeedRoomChartMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGLCloth(on root: SCNNode) {
        if root.childNode(withName: "htHGLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGLCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFeedRoomChartMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGLBase(on root: SCNNode) {
        if root.childNode(withName: "htHGLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGLBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFeedRoomChartMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGLShadow(on root: SCNNode) {
        if root.childNode(withName: "htHGLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGLShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFeedRoomChartMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedRoomChartMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
