import SceneKit
import UIKit

/// Soft HT SoftMonardaLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMonardaLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addMdlBlooms(on: root)
        addMdlStems(on: root)
        addMdlLeaves(on: root)
        addMdlBees(on: root)
        addMdlDew(on: root)
        addMdlGrass(on: root)
        addMdlButterfly(on: root)
        addMdlStone(on: root)
        addMdlSoil(on: root)
        addMdlCloth(on: root)
        addMdlBase(on: root)
        addMdlShadow(on: root)
        polishSoftMonardaLeafMaterials(on: root)
    }

    private static func addMdlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMdlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdlBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMonardaLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.60 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMdlStems(on root: SCNNode) {
        if root.childNode(withName: "htMdlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdlStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMonardaLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.60 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMdlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMdlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdlLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMonardaLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.55)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMdlBees(on root: SCNNode) {
        if root.childNode(withName: "htMdlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdlBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMonardaLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.70)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMdlDew(on root: SCNNode) {
        if root.childNode(withName: "htMdlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdlDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMonardaLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.65)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMdlGrass(on root: SCNNode) {
        if root.childNode(withName: "htMdlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdlGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMonardaLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.50)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMdlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMdlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdlButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMonardaLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.75)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMdlStone(on root: SCNNode) {
        if root.childNode(withName: "htMdlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdlStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMonardaLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.75)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMdlSoil(on root: SCNNode) {
        if root.childNode(withName: "htMdlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdlSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMonardaLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMdlCloth(on root: SCNNode) {
        if root.childNode(withName: "htMdlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdlCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMonardaLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMdlBase(on root: SCNNode) {
        if root.childNode(withName: "htMdlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdlBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMonardaLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMdlShadow(on root: SCNNode) {
        if root.childNode(withName: "htMdlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdlShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMonardaLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMonardaLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
