import SceneKit
import UIKit

/// Soft HT SoftCleaversLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCleaversLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addClfBlooms(on: root)
        addClfStems(on: root)
        addClfLeaves(on: root)
        addClfBees(on: root)
        addClfDew(on: root)
        addClfGrass(on: root)
        addClfButterfly(on: root)
        addClfStone(on: root)
        addClfSoil(on: root)
        addClfCloth(on: root)
        addClfBase(on: root)
        addClfShadow(on: root)
        polishSoftCleaversLeafMaterials(on: root)
    }

    private static func addClfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htClfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClfBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCleaversLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.60 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClfStems(on root: SCNNode) {
        if root.childNode(withName: "htClfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClfStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCleaversLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.60 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addClfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htClfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClfLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCleaversLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.55)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addClfBees(on root: SCNNode) {
        if root.childNode(withName: "htClfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClfBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCleaversLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.70)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClfDew(on root: SCNNode) {
        if root.childNode(withName: "htClfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClfDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCleaversLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.65)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addClfGrass(on root: SCNNode) {
        if root.childNode(withName: "htClfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClfGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCleaversLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.50)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addClfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htClfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClfButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCleaversLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.75)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClfStone(on root: SCNNode) {
        if root.childNode(withName: "htClfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClfStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCleaversLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.75)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addClfSoil(on root: SCNNode) {
        if root.childNode(withName: "htClfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClfSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCleaversLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClfCloth(on root: SCNNode) {
        if root.childNode(withName: "htClfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClfCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCleaversLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClfBase(on root: SCNNode) {
        if root.childNode(withName: "htClfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClfBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCleaversLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClfShadow(on root: SCNNode) {
        if root.childNode(withName: "htClfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClfShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCleaversLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCleaversLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
