import SceneKit
import UIKit

/// Soft HT SoftAngledBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAngledBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDHOBlooms(on: root)
        addDHOStems(on: root)
        addDHOLeaves(on: root)
        addDHOBees(on: root)
        addDHODew(on: root)
        addDHOGrass(on: root)
        addDHOButterfly(on: root)
        addDHOStone(on: root)
        addDHOSoil(on: root)
        addDHOCloth(on: root)
        addDHOBase(on: root)
        addDHOShadow(on: root)
        polishSoftAngledBrushMossCrestMaterials(on: root)
    }

    private static func addDHOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDHOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAngledBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHOStems(on root: SCNNode) {
        if root.childNode(withName: "htDHOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAngledBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDHOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAngledBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDHOBees(on root: SCNNode) {
        if root.childNode(withName: "htDHOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAngledBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHODew(on root: SCNNode) {
        if root.childNode(withName: "htDHODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAngledBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDHOGrass(on root: SCNNode) {
        if root.childNode(withName: "htDHOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAngledBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDHOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDHOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAngledBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHOStone(on root: SCNNode) {
        if root.childNode(withName: "htDHOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAngledBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHOSoil(on root: SCNNode) {
        if root.childNode(withName: "htDHOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAngledBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHOCloth(on root: SCNNode) {
        if root.childNode(withName: "htDHOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAngledBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHOBase(on root: SCNNode) {
        if root.childNode(withName: "htDHOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAngledBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHOShadow(on root: SCNNode) {
        if root.childNode(withName: "htDHOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAngledBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAngledBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
