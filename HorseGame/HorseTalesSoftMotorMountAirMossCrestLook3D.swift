import SceneKit
import UIKit

/// Soft HT SoftMotorMountAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMotorMountAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEMFBlooms(on: root)
        addEMFStems(on: root)
        addEMFLeaves(on: root)
        addEMFBees(on: root)
        addEMFDew(on: root)
        addEMFGrass(on: root)
        addEMFButterfly(on: root)
        addEMFStone(on: root)
        addEMFSoil(on: root)
        addEMFCloth(on: root)
        addEMFBase(on: root)
        addEMFShadow(on: root)
        polishSoftMotorMountAirMossCrestMaterials(on: root)
    }

    private static func addEMFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEMFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMFBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softMotorMountAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMFStems(on root: SCNNode) {
        if root.childNode(withName: "htEMFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMFStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softMotorMountAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEMFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMFLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softMotorMountAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEMFBees(on root: SCNNode) {
        if root.childNode(withName: "htEMFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMFBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softMotorMountAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMFDew(on root: SCNNode) {
        if root.childNode(withName: "htEMFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMFDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softMotorMountAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEMFGrass(on root: SCNNode) {
        if root.childNode(withName: "htEMFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMFGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softMotorMountAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEMFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEMFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMFButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softMotorMountAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMFStone(on root: SCNNode) {
        if root.childNode(withName: "htEMFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMFStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softMotorMountAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMFSoil(on root: SCNNode) {
        if root.childNode(withName: "htEMFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMFSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMotorMountAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMFCloth(on root: SCNNode) {
        if root.childNode(withName: "htEMFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMFCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMotorMountAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMFBase(on root: SCNNode) {
        if root.childNode(withName: "htEMFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMFBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMotorMountAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMFShadow(on root: SCNNode) {
        if root.childNode(withName: "htEMFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMFShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMotorMountAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMotorMountAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
