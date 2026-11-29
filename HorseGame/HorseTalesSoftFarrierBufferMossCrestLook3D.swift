import SceneKit
import UIKit

/// Soft HT SoftFarrierBufferMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarrierBufferMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHNIBlooms(on: root)
        addHNIStems(on: root)
        addHNILeaves(on: root)
        addHNIBees(on: root)
        addHNIDew(on: root)
        addHNIGrass(on: root)
        addHNIButterfly(on: root)
        addHNIStone(on: root)
        addHNISoil(on: root)
        addHNICloth(on: root)
        addHNIBase(on: root)
        addHNIShadow(on: root)
        polishSoftFarrierBufferMossCrestMaterials(on: root)
    }

    private static func addHNIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHNIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarrierBufferMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNIStems(on root: SCNNode) {
        if root.childNode(withName: "htHNIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarrierBufferMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNILeaves(on root: SCNNode) {
        if root.childNode(withName: "htHNILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarrierBufferMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHNIBees(on root: SCNNode) {
        if root.childNode(withName: "htHNIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarrierBufferMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNIDew(on root: SCNNode) {
        if root.childNode(withName: "htHNIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarrierBufferMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHNIGrass(on root: SCNNode) {
        if root.childNode(withName: "htHNIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarrierBufferMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHNIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHNIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarrierBufferMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNIStone(on root: SCNNode) {
        if root.childNode(withName: "htHNIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarrierBufferMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNISoil(on root: SCNNode) {
        if root.childNode(withName: "htHNISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFarrierBufferMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNICloth(on root: SCNNode) {
        if root.childNode(withName: "htHNICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFarrierBufferMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNIBase(on root: SCNNode) {
        if root.childNode(withName: "htHNIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFarrierBufferMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNIShadow(on root: SCNNode) {
        if root.childNode(withName: "htHNIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFarrierBufferMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarrierBufferMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
