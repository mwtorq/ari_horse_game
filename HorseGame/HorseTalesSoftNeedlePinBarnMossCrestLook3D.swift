import SceneKit
import UIKit

/// Soft HT SoftNeedlePinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedlePinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKDIBlooms(on: root)
        addKDIStems(on: root)
        addKDILeaves(on: root)
        addKDIBees(on: root)
        addKDIDew(on: root)
        addKDIGrass(on: root)
        addKDIButterfly(on: root)
        addKDIStone(on: root)
        addKDISoil(on: root)
        addKDICloth(on: root)
        addKDIBase(on: root)
        addKDIShadow(on: root)
        polishSoftNeedlePinBarnMossCrestMaterials(on: root)
    }

    private static func addKDIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKDIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedlePinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDIStems(on root: SCNNode) {
        if root.childNode(withName: "htKDIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedlePinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDILeaves(on root: SCNNode) {
        if root.childNode(withName: "htKDILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedlePinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKDIBees(on root: SCNNode) {
        if root.childNode(withName: "htKDIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedlePinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDIDew(on root: SCNNode) {
        if root.childNode(withName: "htKDIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedlePinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKDIGrass(on root: SCNNode) {
        if root.childNode(withName: "htKDIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedlePinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKDIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKDIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedlePinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDIStone(on root: SCNNode) {
        if root.childNode(withName: "htKDIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedlePinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDISoil(on root: SCNNode) {
        if root.childNode(withName: "htKDISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNeedlePinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDICloth(on root: SCNNode) {
        if root.childNode(withName: "htKDICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNeedlePinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDIBase(on root: SCNNode) {
        if root.childNode(withName: "htKDIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNeedlePinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDIShadow(on root: SCNNode) {
        if root.childNode(withName: "htKDIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNeedlePinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedlePinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
