import SceneKit
import UIKit

/// Soft HT SoftVetKitOintmentMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetKitOintmentMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHLVBlooms(on: root)
        addHLVStems(on: root)
        addHLVLeaves(on: root)
        addHLVBees(on: root)
        addHLVDew(on: root)
        addHLVGrass(on: root)
        addHLVButterfly(on: root)
        addHLVStone(on: root)
        addHLVSoil(on: root)
        addHLVCloth(on: root)
        addHLVBase(on: root)
        addHLVShadow(on: root)
        polishSoftVetKitOintmentMossCrestMaterials(on: root)
    }

    private static func addHLVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHLVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetKitOintmentMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLVStems(on root: SCNNode) {
        if root.childNode(withName: "htHLVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetKitOintmentMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHLVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetKitOintmentMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHLVBees(on root: SCNNode) {
        if root.childNode(withName: "htHLVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetKitOintmentMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLVDew(on root: SCNNode) {
        if root.childNode(withName: "htHLVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetKitOintmentMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHLVGrass(on root: SCNNode) {
        if root.childNode(withName: "htHLVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetKitOintmentMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHLVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHLVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetKitOintmentMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLVStone(on root: SCNNode) {
        if root.childNode(withName: "htHLVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetKitOintmentMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLVSoil(on root: SCNNode) {
        if root.childNode(withName: "htHLVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVetKitOintmentMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLVCloth(on root: SCNNode) {
        if root.childNode(withName: "htHLVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVetKitOintmentMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLVBase(on root: SCNNode) {
        if root.childNode(withName: "htHLVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVetKitOintmentMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLVShadow(on root: SCNNode) {
        if root.childNode(withName: "htHLVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVetKitOintmentMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetKitOintmentMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
