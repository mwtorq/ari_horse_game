import SceneKit
import UIKit

/// Soft HT SoftCardinalLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCardinalLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addCdlBlooms(on: root)
        addCdlStems(on: root)
        addCdlLeaves(on: root)
        addCdlBees(on: root)
        addCdlDew(on: root)
        addCdlGrass(on: root)
        addCdlButterfly(on: root)
        addCdlStone(on: root)
        addCdlSoil(on: root)
        addCdlCloth(on: root)
        addCdlBase(on: root)
        addCdlShadow(on: root)
        polishSoftCardinalLeafMaterials(on: root)
    }

    private static func addCdlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCdlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdlBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCardinalLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.48 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCdlStems(on root: SCNNode) {
        if root.childNode(withName: "htCdlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdlStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCardinalLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.48 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCdlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCdlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdlLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCardinalLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.43)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCdlBees(on root: SCNNode) {
        if root.childNode(withName: "htCdlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdlBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCardinalLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.58)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCdlDew(on root: SCNNode) {
        if root.childNode(withName: "htCdlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdlDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCardinalLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.53)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCdlGrass(on root: SCNNode) {
        if root.childNode(withName: "htCdlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdlGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCardinalLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.38)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCdlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCdlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdlButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCardinalLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.63)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCdlStone(on root: SCNNode) {
        if root.childNode(withName: "htCdlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdlStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCardinalLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.63)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCdlSoil(on root: SCNNode) {
        if root.childNode(withName: "htCdlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdlSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCdlCloth(on root: SCNNode) {
        if root.childNode(withName: "htCdlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdlCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCdlBase(on root: SCNNode) {
        if root.childNode(withName: "htCdlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdlBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCdlShadow(on root: SCNNode) {
        if root.childNode(withName: "htCdlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdlShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCardinalLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
