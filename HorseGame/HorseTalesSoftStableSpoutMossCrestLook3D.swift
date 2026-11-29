import SceneKit
import UIKit

/// Soft HT SoftStableSpoutMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableSpoutMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGQOBlooms(on: root)
        addGQOStems(on: root)
        addGQOLeaves(on: root)
        addGQOBees(on: root)
        addGQODew(on: root)
        addGQOGrass(on: root)
        addGQOButterfly(on: root)
        addGQOStone(on: root)
        addGQOSoil(on: root)
        addGQOCloth(on: root)
        addGQOBase(on: root)
        addGQOShadow(on: root)
        polishSoftStableSpoutMossCrestMaterials(on: root)
    }

    private static func addGQOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGQOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableSpoutMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQOStems(on root: SCNNode) {
        if root.childNode(withName: "htGQOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableSpoutMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGQOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableSpoutMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGQOBees(on root: SCNNode) {
        if root.childNode(withName: "htGQOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableSpoutMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQODew(on root: SCNNode) {
        if root.childNode(withName: "htGQODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableSpoutMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGQOGrass(on root: SCNNode) {
        if root.childNode(withName: "htGQOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableSpoutMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGQOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGQOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableSpoutMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQOStone(on root: SCNNode) {
        if root.childNode(withName: "htGQOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableSpoutMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQOSoil(on root: SCNNode) {
        if root.childNode(withName: "htGQOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStableSpoutMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQOCloth(on root: SCNNode) {
        if root.childNode(withName: "htGQOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStableSpoutMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQOBase(on root: SCNNode) {
        if root.childNode(withName: "htGQOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStableSpoutMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQOShadow(on root: SCNNode) {
        if root.childNode(withName: "htGQOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStableSpoutMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableSpoutMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
