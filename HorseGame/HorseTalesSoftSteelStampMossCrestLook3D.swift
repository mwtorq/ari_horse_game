import SceneKit
import UIKit

/// Soft HT SoftSteelStampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSteelStampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDBMBlooms(on: root)
        addDBMStems(on: root)
        addDBMLeaves(on: root)
        addDBMBees(on: root)
        addDBMDew(on: root)
        addDBMGrass(on: root)
        addDBMButterfly(on: root)
        addDBMStone(on: root)
        addDBMSoil(on: root)
        addDBMCloth(on: root)
        addDBMBase(on: root)
        addDBMShadow(on: root)
        polishSoftSteelStampMossCrestMaterials(on: root)
    }

    private static func addDBMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDBMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSteelStampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBMStems(on root: SCNNode) {
        if root.childNode(withName: "htDBMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSteelStampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDBMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSteelStampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDBMBees(on root: SCNNode) {
        if root.childNode(withName: "htDBMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSteelStampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBMDew(on root: SCNNode) {
        if root.childNode(withName: "htDBMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSteelStampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDBMGrass(on root: SCNNode) {
        if root.childNode(withName: "htDBMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSteelStampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDBMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDBMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSteelStampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBMStone(on root: SCNNode) {
        if root.childNode(withName: "htDBMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSteelStampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBMSoil(on root: SCNNode) {
        if root.childNode(withName: "htDBMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSteelStampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBMCloth(on root: SCNNode) {
        if root.childNode(withName: "htDBMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSteelStampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBMBase(on root: SCNNode) {
        if root.childNode(withName: "htDBMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSteelStampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBMShadow(on root: SCNNode) {
        if root.childNode(withName: "htDBMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSteelStampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSteelStampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
