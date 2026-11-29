import SceneKit
import UIKit

/// Soft HT SoftVetKitVialMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetKitVialMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHLLBlooms(on: root)
        addHLLStems(on: root)
        addHLLLeaves(on: root)
        addHLLBees(on: root)
        addHLLDew(on: root)
        addHLLGrass(on: root)
        addHLLButterfly(on: root)
        addHLLStone(on: root)
        addHLLSoil(on: root)
        addHLLCloth(on: root)
        addHLLBase(on: root)
        addHLLShadow(on: root)
        polishSoftVetKitVialMossCrestMaterials(on: root)
    }

    private static func addHLLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHLLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLLBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetKitVialMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLLStems(on root: SCNNode) {
        if root.childNode(withName: "htHLLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLLStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetKitVialMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHLLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLLLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetKitVialMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHLLBees(on root: SCNNode) {
        if root.childNode(withName: "htHLLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLLBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetKitVialMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLLDew(on root: SCNNode) {
        if root.childNode(withName: "htHLLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLLDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetKitVialMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHLLGrass(on root: SCNNode) {
        if root.childNode(withName: "htHLLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLLGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetKitVialMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHLLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHLLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLLButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetKitVialMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLLStone(on root: SCNNode) {
        if root.childNode(withName: "htHLLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLLStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetKitVialMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLLSoil(on root: SCNNode) {
        if root.childNode(withName: "htHLLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLLSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVetKitVialMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLLCloth(on root: SCNNode) {
        if root.childNode(withName: "htHLLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLLCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVetKitVialMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLLBase(on root: SCNNode) {
        if root.childNode(withName: "htHLLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLLBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVetKitVialMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLLShadow(on root: SCNNode) {
        if root.childNode(withName: "htHLLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLLShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVetKitVialMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetKitVialMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
