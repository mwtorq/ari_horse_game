import SceneKit
import UIKit

/// Soft HT SoftGrackleRoostMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrackleRoostMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBJDBlooms(on: root)
        addBJDStems(on: root)
        addBJDLeaves(on: root)
        addBJDBees(on: root)
        addBJDDew(on: root)
        addBJDGrass(on: root)
        addBJDButterfly(on: root)
        addBJDStone(on: root)
        addBJDSoil(on: root)
        addBJDCloth(on: root)
        addBJDBase(on: root)
        addBJDShadow(on: root)
        polishSoftGrackleRoostMossCrestMaterials(on: root)
    }

    private static func addBJDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBJDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJDBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrackleRoostMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJDStems(on root: SCNNode) {
        if root.childNode(withName: "htBJDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJDStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrackleRoostMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBJDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJDLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrackleRoostMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBJDBees(on root: SCNNode) {
        if root.childNode(withName: "htBJDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJDBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrackleRoostMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJDDew(on root: SCNNode) {
        if root.childNode(withName: "htBJDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJDDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrackleRoostMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBJDGrass(on root: SCNNode) {
        if root.childNode(withName: "htBJDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJDGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrackleRoostMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBJDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBJDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJDButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrackleRoostMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJDStone(on root: SCNNode) {
        if root.childNode(withName: "htBJDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJDStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrackleRoostMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJDSoil(on root: SCNNode) {
        if root.childNode(withName: "htBJDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJDSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGrackleRoostMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJDCloth(on root: SCNNode) {
        if root.childNode(withName: "htBJDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJDCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGrackleRoostMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJDBase(on root: SCNNode) {
        if root.childNode(withName: "htBJDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJDBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGrackleRoostMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJDShadow(on root: SCNNode) {
        if root.childNode(withName: "htBJDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJDShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGrackleRoostMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrackleRoostMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
