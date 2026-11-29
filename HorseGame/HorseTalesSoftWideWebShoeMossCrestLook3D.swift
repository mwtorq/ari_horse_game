import SceneKit
import UIKit

/// Soft HT SoftWideWebShoeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWideWebShoeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCFRBlooms(on: root)
        addCFRStems(on: root)
        addCFRLeaves(on: root)
        addCFRBees(on: root)
        addCFRDew(on: root)
        addCFRGrass(on: root)
        addCFRButterfly(on: root)
        addCFRStone(on: root)
        addCFRSoil(on: root)
        addCFRCloth(on: root)
        addCFRBase(on: root)
        addCFRShadow(on: root)
        polishSoftWideWebShoeMossCrestMaterials(on: root)
    }

    private static func addCFRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCFRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWideWebShoeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFRStems(on root: SCNNode) {
        if root.childNode(withName: "htCFRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWideWebShoeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCFRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWideWebShoeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCFRBees(on root: SCNNode) {
        if root.childNode(withName: "htCFRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWideWebShoeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFRDew(on root: SCNNode) {
        if root.childNode(withName: "htCFRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWideWebShoeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCFRGrass(on root: SCNNode) {
        if root.childNode(withName: "htCFRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWideWebShoeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCFRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCFRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWideWebShoeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFRStone(on root: SCNNode) {
        if root.childNode(withName: "htCFRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWideWebShoeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFRSoil(on root: SCNNode) {
        if root.childNode(withName: "htCFRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWideWebShoeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFRCloth(on root: SCNNode) {
        if root.childNode(withName: "htCFRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWideWebShoeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFRBase(on root: SCNNode) {
        if root.childNode(withName: "htCFRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWideWebShoeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFRShadow(on root: SCNNode) {
        if root.childNode(withName: "htCFRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWideWebShoeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWideWebShoeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
