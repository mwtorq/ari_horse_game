import SceneKit
import UIKit

/// Soft HT SoftIcePickMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIcePickMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDXYBlooms(on: root)
        addDXYStems(on: root)
        addDXYLeaves(on: root)
        addDXYBees(on: root)
        addDXYDew(on: root)
        addDXYGrass(on: root)
        addDXYButterfly(on: root)
        addDXYStone(on: root)
        addDXYSoil(on: root)
        addDXYCloth(on: root)
        addDXYBase(on: root)
        addDXYShadow(on: root)
        polishSoftIcePickMossCrestMaterials(on: root)
    }

    private static func addDXYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDXYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softIcePickMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXYStems(on root: SCNNode) {
        if root.childNode(withName: "htDXYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softIcePickMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDXYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softIcePickMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDXYBees(on root: SCNNode) {
        if root.childNode(withName: "htDXYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softIcePickMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXYDew(on root: SCNNode) {
        if root.childNode(withName: "htDXYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softIcePickMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDXYGrass(on root: SCNNode) {
        if root.childNode(withName: "htDXYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softIcePickMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDXYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDXYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softIcePickMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXYStone(on root: SCNNode) {
        if root.childNode(withName: "htDXYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softIcePickMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXYSoil(on root: SCNNode) {
        if root.childNode(withName: "htDXYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softIcePickMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXYCloth(on root: SCNNode) {
        if root.childNode(withName: "htDXYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softIcePickMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXYBase(on root: SCNNode) {
        if root.childNode(withName: "htDXYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softIcePickMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXYShadow(on root: SCNNode) {
        if root.childNode(withName: "htDXYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softIcePickMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIcePickMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
