import SceneKit
import UIKit

/// Soft HT SoftBadgeSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBadgeSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJMFBlooms(on: root)
        addJMFStems(on: root)
        addJMFLeaves(on: root)
        addJMFBees(on: root)
        addJMFDew(on: root)
        addJMFGrass(on: root)
        addJMFButterfly(on: root)
        addJMFStone(on: root)
        addJMFSoil(on: root)
        addJMFCloth(on: root)
        addJMFBase(on: root)
        addJMFShadow(on: root)
        polishSoftBadgeSilverBarnMossCrestMaterials(on: root)
    }

    private static func addJMFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJMFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBadgeSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMFStems(on root: SCNNode) {
        if root.childNode(withName: "htJMFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBadgeSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJMFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBadgeSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJMFBees(on root: SCNNode) {
        if root.childNode(withName: "htJMFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBadgeSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMFDew(on root: SCNNode) {
        if root.childNode(withName: "htJMFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBadgeSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJMFGrass(on root: SCNNode) {
        if root.childNode(withName: "htJMFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBadgeSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJMFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJMFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBadgeSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMFStone(on root: SCNNode) {
        if root.childNode(withName: "htJMFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBadgeSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMFSoil(on root: SCNNode) {
        if root.childNode(withName: "htJMFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBadgeSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMFCloth(on root: SCNNode) {
        if root.childNode(withName: "htJMFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBadgeSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMFBase(on root: SCNNode) {
        if root.childNode(withName: "htJMFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBadgeSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMFShadow(on root: SCNNode) {
        if root.childNode(withName: "htJMFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBadgeSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBadgeSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
