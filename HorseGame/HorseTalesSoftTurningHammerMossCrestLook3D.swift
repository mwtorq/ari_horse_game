import SceneKit
import UIKit

/// Soft HT SoftTurningHammerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTurningHammerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCDSBlooms(on: root)
        addCDSStems(on: root)
        addCDSLeaves(on: root)
        addCDSBees(on: root)
        addCDSDew(on: root)
        addCDSGrass(on: root)
        addCDSButterfly(on: root)
        addCDSStone(on: root)
        addCDSSoil(on: root)
        addCDSCloth(on: root)
        addCDSBase(on: root)
        addCDSShadow(on: root)
        polishSoftTurningHammerMossCrestMaterials(on: root)
    }

    private static func addCDSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCDSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTurningHammerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDSStems(on root: SCNNode) {
        if root.childNode(withName: "htCDSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTurningHammerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCDSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTurningHammerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCDSBees(on root: SCNNode) {
        if root.childNode(withName: "htCDSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTurningHammerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDSDew(on root: SCNNode) {
        if root.childNode(withName: "htCDSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTurningHammerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCDSGrass(on root: SCNNode) {
        if root.childNode(withName: "htCDSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTurningHammerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCDSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCDSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTurningHammerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDSStone(on root: SCNNode) {
        if root.childNode(withName: "htCDSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTurningHammerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDSSoil(on root: SCNNode) {
        if root.childNode(withName: "htCDSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTurningHammerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDSCloth(on root: SCNNode) {
        if root.childNode(withName: "htCDSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTurningHammerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDSBase(on root: SCNNode) {
        if root.childNode(withName: "htCDSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTurningHammerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDSShadow(on root: SCNNode) {
        if root.childNode(withName: "htCDSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTurningHammerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTurningHammerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
