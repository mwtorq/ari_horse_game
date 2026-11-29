import SceneKit
import UIKit

/// Soft HT SoftSolventTankMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSolventTankMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCTPBlooms(on: root)
        addCTPStems(on: root)
        addCTPLeaves(on: root)
        addCTPBees(on: root)
        addCTPDew(on: root)
        addCTPGrass(on: root)
        addCTPButterfly(on: root)
        addCTPStone(on: root)
        addCTPSoil(on: root)
        addCTPCloth(on: root)
        addCTPBase(on: root)
        addCTPShadow(on: root)
        polishSoftSolventTankMossCrestMaterials(on: root)
    }

    private static func addCTPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCTPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTPBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSolventTankMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTPStems(on root: SCNNode) {
        if root.childNode(withName: "htCTPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTPStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSolventTankMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCTPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTPLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSolventTankMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCTPBees(on root: SCNNode) {
        if root.childNode(withName: "htCTPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTPBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSolventTankMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTPDew(on root: SCNNode) {
        if root.childNode(withName: "htCTPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTPDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSolventTankMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCTPGrass(on root: SCNNode) {
        if root.childNode(withName: "htCTPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTPGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSolventTankMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCTPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCTPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTPButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSolventTankMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTPStone(on root: SCNNode) {
        if root.childNode(withName: "htCTPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTPStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSolventTankMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTPSoil(on root: SCNNode) {
        if root.childNode(withName: "htCTPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTPSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSolventTankMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTPCloth(on root: SCNNode) {
        if root.childNode(withName: "htCTPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTPCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSolventTankMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTPBase(on root: SCNNode) {
        if root.childNode(withName: "htCTPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTPBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSolventTankMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTPShadow(on root: SCNNode) {
        if root.childNode(withName: "htCTPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTPShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSolventTankMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSolventTankMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
