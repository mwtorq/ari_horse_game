import SceneKit
import UIKit

/// Soft HT SoftContourPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftContourPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBDLBlooms(on: root)
        addBDLStems(on: root)
        addBDLLeaves(on: root)
        addBDLBees(on: root)
        addBDLDew(on: root)
        addBDLGrass(on: root)
        addBDLButterfly(on: root)
        addBDLStone(on: root)
        addBDLSoil(on: root)
        addBDLCloth(on: root)
        addBDLBase(on: root)
        addBDLShadow(on: root)
        polishSoftContourPadMossCrestMaterials(on: root)
    }

    private static func addBDLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBDLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDLBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softContourPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDLStems(on root: SCNNode) {
        if root.childNode(withName: "htBDLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDLStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softContourPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBDLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDLLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softContourPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBDLBees(on root: SCNNode) {
        if root.childNode(withName: "htBDLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDLBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softContourPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDLDew(on root: SCNNode) {
        if root.childNode(withName: "htBDLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDLDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softContourPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBDLGrass(on root: SCNNode) {
        if root.childNode(withName: "htBDLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDLGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softContourPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBDLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBDLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDLButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softContourPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDLStone(on root: SCNNode) {
        if root.childNode(withName: "htBDLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDLStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softContourPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDLSoil(on root: SCNNode) {
        if root.childNode(withName: "htBDLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDLSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softContourPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDLCloth(on root: SCNNode) {
        if root.childNode(withName: "htBDLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDLCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softContourPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDLBase(on root: SCNNode) {
        if root.childNode(withName: "htBDLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDLBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softContourPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDLShadow(on root: SCNNode) {
        if root.childNode(withName: "htBDLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDLShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softContourPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftContourPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
