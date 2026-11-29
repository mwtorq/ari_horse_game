import SceneKit
import UIKit

/// Soft HT SoftElevatorBitRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftElevatorBitRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGLRBlooms(on: root)
        addGLRStems(on: root)
        addGLRLeaves(on: root)
        addGLRBees(on: root)
        addGLRDew(on: root)
        addGLRGrass(on: root)
        addGLRButterfly(on: root)
        addGLRStone(on: root)
        addGLRSoil(on: root)
        addGLRCloth(on: root)
        addGLRBase(on: root)
        addGLRShadow(on: root)
        polishSoftElevatorBitRaceMossCrestMaterials(on: root)
    }

    private static func addGLRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGLRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLRBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softElevatorBitRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLRStems(on root: SCNNode) {
        if root.childNode(withName: "htGLRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLRStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softElevatorBitRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGLRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLRLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softElevatorBitRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGLRBees(on root: SCNNode) {
        if root.childNode(withName: "htGLRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLRBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softElevatorBitRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLRDew(on root: SCNNode) {
        if root.childNode(withName: "htGLRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLRDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softElevatorBitRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGLRGrass(on root: SCNNode) {
        if root.childNode(withName: "htGLRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLRGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softElevatorBitRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGLRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGLRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLRButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softElevatorBitRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLRStone(on root: SCNNode) {
        if root.childNode(withName: "htGLRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLRStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softElevatorBitRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLRSoil(on root: SCNNode) {
        if root.childNode(withName: "htGLRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLRSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softElevatorBitRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLRCloth(on root: SCNNode) {
        if root.childNode(withName: "htGLRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLRCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softElevatorBitRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLRBase(on root: SCNNode) {
        if root.childNode(withName: "htGLRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLRBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softElevatorBitRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLRShadow(on root: SCNNode) {
        if root.childNode(withName: "htGLRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLRShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softElevatorBitRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftElevatorBitRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
