import SceneKit
import UIKit

/// Soft HT SoftNumberBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumberBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIMOBlooms(on: root)
        addIMOStems(on: root)
        addIMOLeaves(on: root)
        addIMOBees(on: root)
        addIMODew(on: root)
        addIMOGrass(on: root)
        addIMOButterfly(on: root)
        addIMOStone(on: root)
        addIMOSoil(on: root)
        addIMOCloth(on: root)
        addIMOBase(on: root)
        addIMOShadow(on: root)
        polishSoftNumberBrushMossCrestMaterials(on: root)
    }

    private static func addIMOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIMOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumberBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMOStems(on root: SCNNode) {
        if root.childNode(withName: "htIMOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumberBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIMOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumberBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIMOBees(on root: SCNNode) {
        if root.childNode(withName: "htIMOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumberBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMODew(on root: SCNNode) {
        if root.childNode(withName: "htIMODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumberBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIMOGrass(on root: SCNNode) {
        if root.childNode(withName: "htIMOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumberBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIMOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIMOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumberBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMOStone(on root: SCNNode) {
        if root.childNode(withName: "htIMOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumberBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMOSoil(on root: SCNNode) {
        if root.childNode(withName: "htIMOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNumberBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMOCloth(on root: SCNNode) {
        if root.childNode(withName: "htIMOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNumberBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMOBase(on root: SCNNode) {
        if root.childNode(withName: "htIMOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNumberBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMOShadow(on root: SCNNode) {
        if root.childNode(withName: "htIMOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNumberBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumberBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
