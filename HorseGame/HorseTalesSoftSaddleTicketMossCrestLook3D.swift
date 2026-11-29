import SceneKit
import UIKit

/// Soft HT SoftSaddleTicketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleTicketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBDOBlooms(on: root)
        addBDOStems(on: root)
        addBDOLeaves(on: root)
        addBDOBees(on: root)
        addBDODew(on: root)
        addBDOGrass(on: root)
        addBDOButterfly(on: root)
        addBDOStone(on: root)
        addBDOSoil(on: root)
        addBDOCloth(on: root)
        addBDOBase(on: root)
        addBDOShadow(on: root)
        polishSoftSaddleTicketMossCrestMaterials(on: root)
    }

    private static func addBDOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBDOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleTicketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDOStems(on root: SCNNode) {
        if root.childNode(withName: "htBDOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleTicketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBDOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleTicketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBDOBees(on root: SCNNode) {
        if root.childNode(withName: "htBDOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleTicketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDODew(on root: SCNNode) {
        if root.childNode(withName: "htBDODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleTicketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBDOGrass(on root: SCNNode) {
        if root.childNode(withName: "htBDOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleTicketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBDOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBDOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleTicketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDOStone(on root: SCNNode) {
        if root.childNode(withName: "htBDOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleTicketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDOSoil(on root: SCNNode) {
        if root.childNode(withName: "htBDOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaddleTicketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDOCloth(on root: SCNNode) {
        if root.childNode(withName: "htBDOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaddleTicketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDOBase(on root: SCNNode) {
        if root.childNode(withName: "htBDOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaddleTicketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDOShadow(on root: SCNNode) {
        if root.childNode(withName: "htBDOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaddleTicketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleTicketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
