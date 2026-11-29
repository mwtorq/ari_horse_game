import SceneKit
import UIKit

/// Soft HT SoftFleabaneLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFleabaneLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addFlfBlooms(on: root)
        addFlfStems(on: root)
        addFlfLeaves(on: root)
        addFlfBees(on: root)
        addFlfDew(on: root)
        addFlfGrass(on: root)
        addFlfButterfly(on: root)
        addFlfStone(on: root)
        addFlfSoil(on: root)
        addFlfCloth(on: root)
        addFlfBase(on: root)
        addFlfShadow(on: root)
        polishSoftFleabaneLeafMaterials(on: root)
    }

    private static func addFlfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFlfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlfBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFleabaneLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.60 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFlfStems(on root: SCNNode) {
        if root.childNode(withName: "htFlfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlfStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFleabaneLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.60 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFlfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFlfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlfLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFleabaneLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.55)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFlfBees(on root: SCNNode) {
        if root.childNode(withName: "htFlfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlfBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFleabaneLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.70)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFlfDew(on root: SCNNode) {
        if root.childNode(withName: "htFlfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlfDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFleabaneLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.65)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFlfGrass(on root: SCNNode) {
        if root.childNode(withName: "htFlfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlfGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFleabaneLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.50)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFlfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFlfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlfButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFleabaneLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.75)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFlfStone(on root: SCNNode) {
        if root.childNode(withName: "htFlfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlfStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFleabaneLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.75)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFlfSoil(on root: SCNNode) {
        if root.childNode(withName: "htFlfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlfSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFleabaneLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFlfCloth(on root: SCNNode) {
        if root.childNode(withName: "htFlfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlfCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFleabaneLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFlfBase(on root: SCNNode) {
        if root.childNode(withName: "htFlfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlfBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFleabaneLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFlfShadow(on root: SCNNode) {
        if root.childNode(withName: "htFlfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlfShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFleabaneLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFleabaneLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
