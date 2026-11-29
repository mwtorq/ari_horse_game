import SceneKit
import UIKit

/// Soft HT SoftVetKitBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetKitBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHMFBlooms(on: root)
        addHMFStems(on: root)
        addHMFLeaves(on: root)
        addHMFBees(on: root)
        addHMFDew(on: root)
        addHMFGrass(on: root)
        addHMFButterfly(on: root)
        addHMFStone(on: root)
        addHMFSoil(on: root)
        addHMFCloth(on: root)
        addHMFBase(on: root)
        addHMFShadow(on: root)
        polishSoftVetKitBagMossCrestMaterials(on: root)
    }

    private static func addHMFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHMFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetKitBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMFStems(on root: SCNNode) {
        if root.childNode(withName: "htHMFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetKitBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHMFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetKitBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHMFBees(on root: SCNNode) {
        if root.childNode(withName: "htHMFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetKitBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMFDew(on root: SCNNode) {
        if root.childNode(withName: "htHMFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetKitBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHMFGrass(on root: SCNNode) {
        if root.childNode(withName: "htHMFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetKitBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHMFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHMFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetKitBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMFStone(on root: SCNNode) {
        if root.childNode(withName: "htHMFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetKitBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMFSoil(on root: SCNNode) {
        if root.childNode(withName: "htHMFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVetKitBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMFCloth(on root: SCNNode) {
        if root.childNode(withName: "htHMFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVetKitBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMFBase(on root: SCNNode) {
        if root.childNode(withName: "htHMFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVetKitBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMFShadow(on root: SCNNode) {
        if root.childNode(withName: "htHMFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVetKitBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetKitBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
