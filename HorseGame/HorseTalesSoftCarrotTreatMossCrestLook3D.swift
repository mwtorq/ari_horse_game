import SceneKit
import UIKit

/// Soft HT SoftCarrotTreatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCarrotTreatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAVABlooms(on: root)
        addAVAStems(on: root)
        addAVALeaves(on: root)
        addAVABees(on: root)
        addAVADew(on: root)
        addAVAGrass(on: root)
        addAVAButterfly(on: root)
        addAVAStone(on: root)
        addAVASoil(on: root)
        addAVACloth(on: root)
        addAVABase(on: root)
        addAVAShadow(on: root)
        polishSoftCarrotTreatMossCrestMaterials(on: root)
    }

    private static func addAVABlooms(on root: SCNNode) {
        if root.childNode(withName: "htAVABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCarrotTreatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVAStems(on root: SCNNode) {
        if root.childNode(withName: "htAVAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCarrotTreatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVALeaves(on root: SCNNode) {
        if root.childNode(withName: "htAVALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCarrotTreatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAVABees(on root: SCNNode) {
        if root.childNode(withName: "htAVABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCarrotTreatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVADew(on root: SCNNode) {
        if root.childNode(withName: "htAVADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCarrotTreatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAVAGrass(on root: SCNNode) {
        if root.childNode(withName: "htAVAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCarrotTreatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAVAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAVAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCarrotTreatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVAStone(on root: SCNNode) {
        if root.childNode(withName: "htAVAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCarrotTreatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVASoil(on root: SCNNode) {
        if root.childNode(withName: "htAVASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCarrotTreatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVACloth(on root: SCNNode) {
        if root.childNode(withName: "htAVACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCarrotTreatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVABase(on root: SCNNode) {
        if root.childNode(withName: "htAVABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCarrotTreatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVAShadow(on root: SCNNode) {
        if root.childNode(withName: "htAVAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCarrotTreatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCarrotTreatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
