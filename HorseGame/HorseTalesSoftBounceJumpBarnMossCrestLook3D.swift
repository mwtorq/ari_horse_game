import SceneKit
import UIKit

/// Soft HT SoftBounceJumpBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBounceJumpBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFOFBlooms(on: root)
        addFOFStems(on: root)
        addFOFLeaves(on: root)
        addFOFBees(on: root)
        addFOFDew(on: root)
        addFOFGrass(on: root)
        addFOFButterfly(on: root)
        addFOFStone(on: root)
        addFOFSoil(on: root)
        addFOFCloth(on: root)
        addFOFBase(on: root)
        addFOFShadow(on: root)
        polishSoftBounceJumpBarnMossCrestMaterials(on: root)
    }

    private static func addFOFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFOFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBounceJumpBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOFStems(on root: SCNNode) {
        if root.childNode(withName: "htFOFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBounceJumpBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFOFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBounceJumpBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFOFBees(on root: SCNNode) {
        if root.childNode(withName: "htFOFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBounceJumpBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOFDew(on root: SCNNode) {
        if root.childNode(withName: "htFOFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBounceJumpBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFOFGrass(on root: SCNNode) {
        if root.childNode(withName: "htFOFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBounceJumpBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFOFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFOFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBounceJumpBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOFStone(on root: SCNNode) {
        if root.childNode(withName: "htFOFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBounceJumpBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOFSoil(on root: SCNNode) {
        if root.childNode(withName: "htFOFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBounceJumpBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOFCloth(on root: SCNNode) {
        if root.childNode(withName: "htFOFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBounceJumpBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOFBase(on root: SCNNode) {
        if root.childNode(withName: "htFOFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBounceJumpBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOFShadow(on root: SCNNode) {
        if root.childNode(withName: "htFOFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBounceJumpBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBounceJumpBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
