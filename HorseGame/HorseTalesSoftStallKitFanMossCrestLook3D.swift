import SceneKit
import UIKit

/// Soft HT SoftStallKitFanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallKitFanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHJLBlooms(on: root)
        addHJLStems(on: root)
        addHJLLeaves(on: root)
        addHJLBees(on: root)
        addHJLDew(on: root)
        addHJLGrass(on: root)
        addHJLButterfly(on: root)
        addHJLStone(on: root)
        addHJLSoil(on: root)
        addHJLCloth(on: root)
        addHJLBase(on: root)
        addHJLShadow(on: root)
        polishSoftStallKitFanMossCrestMaterials(on: root)
    }

    private static func addHJLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHJLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJLBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallKitFanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJLStems(on root: SCNNode) {
        if root.childNode(withName: "htHJLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJLStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallKitFanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHJLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJLLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallKitFanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHJLBees(on root: SCNNode) {
        if root.childNode(withName: "htHJLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJLBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallKitFanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJLDew(on root: SCNNode) {
        if root.childNode(withName: "htHJLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJLDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallKitFanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHJLGrass(on root: SCNNode) {
        if root.childNode(withName: "htHJLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJLGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallKitFanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHJLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHJLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJLButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallKitFanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJLStone(on root: SCNNode) {
        if root.childNode(withName: "htHJLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJLStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallKitFanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJLSoil(on root: SCNNode) {
        if root.childNode(withName: "htHJLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJLSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStallKitFanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJLCloth(on root: SCNNode) {
        if root.childNode(withName: "htHJLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJLCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStallKitFanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJLBase(on root: SCNNode) {
        if root.childNode(withName: "htHJLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJLBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStallKitFanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJLShadow(on root: SCNNode) {
        if root.childNode(withName: "htHJLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJLShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStallKitFanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallKitFanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
