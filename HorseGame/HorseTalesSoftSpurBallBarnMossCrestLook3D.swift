import SceneKit
import UIKit

/// Soft HT SoftSpurBallBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurBallBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIBMBlooms(on: root)
        addIBMStems(on: root)
        addIBMLeaves(on: root)
        addIBMBees(on: root)
        addIBMDew(on: root)
        addIBMGrass(on: root)
        addIBMButterfly(on: root)
        addIBMStone(on: root)
        addIBMSoil(on: root)
        addIBMCloth(on: root)
        addIBMBase(on: root)
        addIBMShadow(on: root)
        polishSoftSpurBallBarnMossCrestMaterials(on: root)
    }

    private static func addIBMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIBMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurBallBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBMStems(on root: SCNNode) {
        if root.childNode(withName: "htIBMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurBallBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIBMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurBallBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIBMBees(on root: SCNNode) {
        if root.childNode(withName: "htIBMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurBallBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBMDew(on root: SCNNode) {
        if root.childNode(withName: "htIBMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurBallBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIBMGrass(on root: SCNNode) {
        if root.childNode(withName: "htIBMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurBallBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIBMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIBMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurBallBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBMStone(on root: SCNNode) {
        if root.childNode(withName: "htIBMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurBallBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBMSoil(on root: SCNNode) {
        if root.childNode(withName: "htIBMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpurBallBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBMCloth(on root: SCNNode) {
        if root.childNode(withName: "htIBMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpurBallBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBMBase(on root: SCNNode) {
        if root.childNode(withName: "htIBMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpurBallBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBMShadow(on root: SCNNode) {
        if root.childNode(withName: "htIBMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpurBallBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurBallBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
