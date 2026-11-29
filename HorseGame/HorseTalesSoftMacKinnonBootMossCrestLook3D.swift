import SceneKit
import UIKit

/// Soft HT SoftMacKinnonBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMacKinnonBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFAFBlooms(on: root)
        addFAFStems(on: root)
        addFAFLeaves(on: root)
        addFAFBees(on: root)
        addFAFDew(on: root)
        addFAFGrass(on: root)
        addFAFButterfly(on: root)
        addFAFStone(on: root)
        addFAFSoil(on: root)
        addFAFCloth(on: root)
        addFAFBase(on: root)
        addFAFShadow(on: root)
        polishSoftMacKinnonBootMossCrestMaterials(on: root)
    }

    private static func addFAFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFAFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMacKinnonBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAFStems(on root: SCNNode) {
        if root.childNode(withName: "htFAFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMacKinnonBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFAFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMacKinnonBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFAFBees(on root: SCNNode) {
        if root.childNode(withName: "htFAFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMacKinnonBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAFDew(on root: SCNNode) {
        if root.childNode(withName: "htFAFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMacKinnonBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFAFGrass(on root: SCNNode) {
        if root.childNode(withName: "htFAFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMacKinnonBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFAFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFAFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMacKinnonBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAFStone(on root: SCNNode) {
        if root.childNode(withName: "htFAFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMacKinnonBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAFSoil(on root: SCNNode) {
        if root.childNode(withName: "htFAFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMacKinnonBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAFCloth(on root: SCNNode) {
        if root.childNode(withName: "htFAFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMacKinnonBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAFBase(on root: SCNNode) {
        if root.childNode(withName: "htFAFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMacKinnonBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAFShadow(on root: SCNNode) {
        if root.childNode(withName: "htFAFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMacKinnonBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMacKinnonBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
