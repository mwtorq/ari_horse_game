import SceneKit
import UIKit

/// Soft HT SoftBitGuardRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitGuardRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGLEBlooms(on: root)
        addGLEStems(on: root)
        addGLELeaves(on: root)
        addGLEBees(on: root)
        addGLEDew(on: root)
        addGLEGrass(on: root)
        addGLEButterfly(on: root)
        addGLEStone(on: root)
        addGLESoil(on: root)
        addGLECloth(on: root)
        addGLEBase(on: root)
        addGLEShadow(on: root)
        polishSoftBitGuardRaceMossCrestMaterials(on: root)
    }

    private static func addGLEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGLEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitGuardRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLEStems(on root: SCNNode) {
        if root.childNode(withName: "htGLEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitGuardRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLELeaves(on root: SCNNode) {
        if root.childNode(withName: "htGLELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitGuardRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGLEBees(on root: SCNNode) {
        if root.childNode(withName: "htGLEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitGuardRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLEDew(on root: SCNNode) {
        if root.childNode(withName: "htGLEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitGuardRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGLEGrass(on root: SCNNode) {
        if root.childNode(withName: "htGLEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitGuardRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGLEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGLEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitGuardRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLEStone(on root: SCNNode) {
        if root.childNode(withName: "htGLEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitGuardRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLESoil(on root: SCNNode) {
        if root.childNode(withName: "htGLESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBitGuardRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLECloth(on root: SCNNode) {
        if root.childNode(withName: "htGLECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBitGuardRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLEBase(on root: SCNNode) {
        if root.childNode(withName: "htGLEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBitGuardRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLEShadow(on root: SCNNode) {
        if root.childNode(withName: "htGLEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBitGuardRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitGuardRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
