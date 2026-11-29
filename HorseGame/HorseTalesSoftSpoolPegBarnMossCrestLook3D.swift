import SceneKit
import UIKit

/// Soft HT SoftSpoolPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpoolPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKBOBlooms(on: root)
        addKBOStems(on: root)
        addKBOLeaves(on: root)
        addKBOBees(on: root)
        addKBODew(on: root)
        addKBOGrass(on: root)
        addKBOButterfly(on: root)
        addKBOStone(on: root)
        addKBOSoil(on: root)
        addKBOCloth(on: root)
        addKBOBase(on: root)
        addKBOShadow(on: root)
        polishSoftSpoolPegBarnMossCrestMaterials(on: root)
    }

    private static func addKBOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKBOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpoolPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBOStems(on root: SCNNode) {
        if root.childNode(withName: "htKBOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpoolPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKBOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpoolPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKBOBees(on root: SCNNode) {
        if root.childNode(withName: "htKBOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpoolPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBODew(on root: SCNNode) {
        if root.childNode(withName: "htKBODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpoolPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKBOGrass(on root: SCNNode) {
        if root.childNode(withName: "htKBOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpoolPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKBOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKBOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpoolPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBOStone(on root: SCNNode) {
        if root.childNode(withName: "htKBOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpoolPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBOSoil(on root: SCNNode) {
        if root.childNode(withName: "htKBOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpoolPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBOCloth(on root: SCNNode) {
        if root.childNode(withName: "htKBOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpoolPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBOBase(on root: SCNNode) {
        if root.childNode(withName: "htKBOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpoolPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBOShadow(on root: SCNNode) {
        if root.childNode(withName: "htKBOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpoolPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpoolPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
