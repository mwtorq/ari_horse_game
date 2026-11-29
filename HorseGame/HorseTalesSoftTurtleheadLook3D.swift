import SceneKit
import UIKit

/// Soft HT SoftTurtlehead accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTurtleheadLook3D {

    static func applyAll(on root: SCNNode) {
        addTrhBlooms(on: root)
        addTrhStems(on: root)
        addTrhLeaves(on: root)
        addTrhBees(on: root)
        addTrhDew(on: root)
        addTrhGrass(on: root)
        addTrhButterfly(on: root)
        addTrhStone(on: root)
        addTrhSoil(on: root)
        addTrhCloth(on: root)
        addTrhBase(on: root)
        addTrhShadow(on: root)
        polishSoftTurtleheadMaterials(on: root)
    }

    private static func addTrhBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTrhBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrhBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTurtleheadBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.58 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrhStems(on root: SCNNode) {
        if root.childNode(withName: "htTrhStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrhStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTurtleheadStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.58 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTrhLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTrhLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrhLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTurtleheadLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.53)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTrhBees(on root: SCNNode) {
        if root.childNode(withName: "htTrhBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrhBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTurtleheadBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.68)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrhDew(on root: SCNNode) {
        if root.childNode(withName: "htTrhDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrhDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTurtleheadDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.63)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTrhGrass(on root: SCNNode) {
        if root.childNode(withName: "htTrhGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrhGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTurtleheadGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.48)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTrhButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTrhButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrhButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTurtleheadButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.73)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrhStone(on root: SCNNode) {
        if root.childNode(withName: "htTrhStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrhStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTurtleheadStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.73)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTrhSoil(on root: SCNNode) {
        if root.childNode(withName: "htTrhSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrhSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurtleheadSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrhCloth(on root: SCNNode) {
        if root.childNode(withName: "htTrhCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrhCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurtleheadCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrhBase(on root: SCNNode) {
        if root.childNode(withName: "htTrhBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrhBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurtleheadBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrhShadow(on root: SCNNode) {
        if root.childNode(withName: "htTrhShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrhShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurtleheadShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTurtleheadMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
