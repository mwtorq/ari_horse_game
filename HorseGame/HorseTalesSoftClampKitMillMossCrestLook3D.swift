import SceneKit
import UIKit

/// Soft HT SoftClampKitMillMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClampKitMillMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEGSBlooms(on: root)
        addEGSStems(on: root)
        addEGSLeaves(on: root)
        addEGSBees(on: root)
        addEGSDew(on: root)
        addEGSGrass(on: root)
        addEGSButterfly(on: root)
        addEGSStone(on: root)
        addEGSSoil(on: root)
        addEGSCloth(on: root)
        addEGSBase(on: root)
        addEGSShadow(on: root)
        polishSoftClampKitMillMossCrestMaterials(on: root)
    }

    private static func addEGSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEGSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softClampKitMillMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGSStems(on root: SCNNode) {
        if root.childNode(withName: "htEGSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softClampKitMillMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEGSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softClampKitMillMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEGSBees(on root: SCNNode) {
        if root.childNode(withName: "htEGSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softClampKitMillMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGSDew(on root: SCNNode) {
        if root.childNode(withName: "htEGSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softClampKitMillMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEGSGrass(on root: SCNNode) {
        if root.childNode(withName: "htEGSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softClampKitMillMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEGSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEGSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softClampKitMillMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGSStone(on root: SCNNode) {
        if root.childNode(withName: "htEGSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softClampKitMillMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGSSoil(on root: SCNNode) {
        if root.childNode(withName: "htEGSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softClampKitMillMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGSCloth(on root: SCNNode) {
        if root.childNode(withName: "htEGSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softClampKitMillMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGSBase(on root: SCNNode) {
        if root.childNode(withName: "htEGSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softClampKitMillMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGSShadow(on root: SCNNode) {
        if root.childNode(withName: "htEGSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softClampKitMillMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClampKitMillMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
