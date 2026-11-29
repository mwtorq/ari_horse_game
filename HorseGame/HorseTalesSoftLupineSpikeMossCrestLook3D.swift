import SceneKit
import UIKit

/// Soft HT SoftLupineSpikeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLupineSpikeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAAFBlooms(on: root)
        addAAFStems(on: root)
        addAAFLeaves(on: root)
        addAAFBees(on: root)
        addAAFDew(on: root)
        addAAFGrass(on: root)
        addAAFButterfly(on: root)
        addAAFStone(on: root)
        addAAFSoil(on: root)
        addAAFCloth(on: root)
        addAAFBase(on: root)
        addAAFShadow(on: root)
        polishSoftLupineSpikeMossCrestMaterials(on: root)
    }

    private static func addAAFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAAFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAFBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softLupineSpikeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAFStems(on root: SCNNode) {
        if root.childNode(withName: "htAAFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAFStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softLupineSpikeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAAFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAFLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softLupineSpikeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAAFBees(on root: SCNNode) {
        if root.childNode(withName: "htAAFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAFBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softLupineSpikeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAFDew(on root: SCNNode) {
        if root.childNode(withName: "htAAFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAFDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softLupineSpikeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAAFGrass(on root: SCNNode) {
        if root.childNode(withName: "htAAFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAFGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softLupineSpikeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAAFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAAFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAFButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softLupineSpikeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAFStone(on root: SCNNode) {
        if root.childNode(withName: "htAAFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAFStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softLupineSpikeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAFSoil(on root: SCNNode) {
        if root.childNode(withName: "htAAFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAFSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLupineSpikeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAFCloth(on root: SCNNode) {
        if root.childNode(withName: "htAAFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAFCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLupineSpikeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAFBase(on root: SCNNode) {
        if root.childNode(withName: "htAAFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAFBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLupineSpikeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAFShadow(on root: SCNNode) {
        if root.childNode(withName: "htAAFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAFShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLupineSpikeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLupineSpikeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
