import SceneKit
import UIKit

/// Soft HT SoftChafingDishMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChafingDishMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDXFBlooms(on: root)
        addDXFStems(on: root)
        addDXFLeaves(on: root)
        addDXFBees(on: root)
        addDXFDew(on: root)
        addDXFGrass(on: root)
        addDXFButterfly(on: root)
        addDXFStone(on: root)
        addDXFSoil(on: root)
        addDXFCloth(on: root)
        addDXFBase(on: root)
        addDXFShadow(on: root)
        polishSoftChafingDishMossCrestMaterials(on: root)
    }

    private static func addDXFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDXFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softChafingDishMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXFStems(on root: SCNNode) {
        if root.childNode(withName: "htDXFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softChafingDishMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDXFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softChafingDishMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDXFBees(on root: SCNNode) {
        if root.childNode(withName: "htDXFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softChafingDishMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXFDew(on root: SCNNode) {
        if root.childNode(withName: "htDXFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softChafingDishMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDXFGrass(on root: SCNNode) {
        if root.childNode(withName: "htDXFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softChafingDishMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDXFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDXFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softChafingDishMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXFStone(on root: SCNNode) {
        if root.childNode(withName: "htDXFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softChafingDishMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXFSoil(on root: SCNNode) {
        if root.childNode(withName: "htDXFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChafingDishMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXFCloth(on root: SCNNode) {
        if root.childNode(withName: "htDXFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChafingDishMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXFBase(on root: SCNNode) {
        if root.childNode(withName: "htDXFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChafingDishMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXFShadow(on root: SCNNode) {
        if root.childNode(withName: "htDXFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChafingDishMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChafingDishMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
