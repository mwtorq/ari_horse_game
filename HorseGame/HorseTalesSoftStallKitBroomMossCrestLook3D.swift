import SceneKit
import UIKit

/// Soft HT SoftStallKitBroomMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallKitBroomMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHIXBlooms(on: root)
        addHIXStems(on: root)
        addHIXLeaves(on: root)
        addHIXBees(on: root)
        addHIXDew(on: root)
        addHIXGrass(on: root)
        addHIXButterfly(on: root)
        addHIXStone(on: root)
        addHIXSoil(on: root)
        addHIXCloth(on: root)
        addHIXBase(on: root)
        addHIXShadow(on: root)
        polishSoftStallKitBroomMossCrestMaterials(on: root)
    }

    private static func addHIXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHIXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIXBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallKitBroomMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIXStems(on root: SCNNode) {
        if root.childNode(withName: "htHIXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIXStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallKitBroomMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHIXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIXLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallKitBroomMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHIXBees(on root: SCNNode) {
        if root.childNode(withName: "htHIXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIXBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallKitBroomMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIXDew(on root: SCNNode) {
        if root.childNode(withName: "htHIXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIXDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallKitBroomMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHIXGrass(on root: SCNNode) {
        if root.childNode(withName: "htHIXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIXGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallKitBroomMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHIXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHIXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIXButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallKitBroomMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIXStone(on root: SCNNode) {
        if root.childNode(withName: "htHIXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIXStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallKitBroomMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIXSoil(on root: SCNNode) {
        if root.childNode(withName: "htHIXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIXSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStallKitBroomMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIXCloth(on root: SCNNode) {
        if root.childNode(withName: "htHIXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIXCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStallKitBroomMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIXBase(on root: SCNNode) {
        if root.childNode(withName: "htHIXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIXBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStallKitBroomMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIXShadow(on root: SCNNode) {
        if root.childNode(withName: "htHIXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIXShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStallKitBroomMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallKitBroomMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
