import SceneKit
import UIKit

/// Soft HT SoftSaltSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaltSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPleBlooms(on: root)
        addPleStems(on: root)
        addPleLeaves(on: root)
        addPleBees(on: root)
        addPleDew(on: root)
        addPleGrass(on: root)
        addPleButterfly(on: root)
        addPleStone(on: root)
        addPleSoil(on: root)
        addPleCloth(on: root)
        addPleBase(on: root)
        addPleShadow(on: root)
        polishSoftSaltSprayMossCrestMaterials(on: root)
    }

    private static func addPleBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPleBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPleBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaltSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPleStems(on root: SCNNode) {
        if root.childNode(withName: "htPleStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPleStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaltSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPleLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPleLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPleLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaltSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPleBees(on root: SCNNode) {
        if root.childNode(withName: "htPleBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPleBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaltSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPleDew(on root: SCNNode) {
        if root.childNode(withName: "htPleDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPleDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaltSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPleGrass(on root: SCNNode) {
        if root.childNode(withName: "htPleGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPleGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaltSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPleButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPleButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPleButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaltSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPleStone(on root: SCNNode) {
        if root.childNode(withName: "htPleStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPleStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaltSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPleSoil(on root: SCNNode) {
        if root.childNode(withName: "htPleSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPleSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaltSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPleCloth(on root: SCNNode) {
        if root.childNode(withName: "htPleCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPleCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaltSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPleBase(on root: SCNNode) {
        if root.childNode(withName: "htPleBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPleBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaltSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPleShadow(on root: SCNNode) {
        if root.childNode(withName: "htPleShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPleShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaltSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaltSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
