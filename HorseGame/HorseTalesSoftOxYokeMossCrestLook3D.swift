import SceneKit
import UIKit

/// Soft HT SoftOxYokeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOxYokeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBZFBlooms(on: root)
        addBZFStems(on: root)
        addBZFLeaves(on: root)
        addBZFBees(on: root)
        addBZFDew(on: root)
        addBZFGrass(on: root)
        addBZFButterfly(on: root)
        addBZFStone(on: root)
        addBZFSoil(on: root)
        addBZFCloth(on: root)
        addBZFBase(on: root)
        addBZFShadow(on: root)
        polishSoftOxYokeMossCrestMaterials(on: root)
    }

    private static func addBZFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBZFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softOxYokeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZFStems(on root: SCNNode) {
        if root.childNode(withName: "htBZFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softOxYokeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBZFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softOxYokeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBZFBees(on root: SCNNode) {
        if root.childNode(withName: "htBZFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softOxYokeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZFDew(on root: SCNNode) {
        if root.childNode(withName: "htBZFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softOxYokeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBZFGrass(on root: SCNNode) {
        if root.childNode(withName: "htBZFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softOxYokeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBZFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBZFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softOxYokeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZFStone(on root: SCNNode) {
        if root.childNode(withName: "htBZFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softOxYokeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZFSoil(on root: SCNNode) {
        if root.childNode(withName: "htBZFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOxYokeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZFCloth(on root: SCNNode) {
        if root.childNode(withName: "htBZFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOxYokeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZFBase(on root: SCNNode) {
        if root.childNode(withName: "htBZFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOxYokeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZFShadow(on root: SCNNode) {
        if root.childNode(withName: "htBZFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOxYokeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOxYokeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
